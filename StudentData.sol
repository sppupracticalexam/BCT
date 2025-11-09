// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/*
    Title: Student Data Smart Contract
    Description: Demonstrates Structures, Arrays, Fallback, and Receive functions in Solidity.
*/

contract StudentData {

    // -------------------------
    // STRUCTURE
    // -------------------------
    struct Student {
        uint rollNo;
        string name;
        uint marks;
    }

    // -------------------------
    // ARRAY to store student records
    // -------------------------
    Student[] public students;

    // -------------------------
    // EVENT to log Ether received (for fallback/receive)
    // -------------------------
    event Received(address sender, uint amount, string message);

    // -------------------------
    // FUNCTION to add a new student
    // -------------------------
    function addStudent(uint _rollNo, string memory _name, uint _marks) public {
        students.push(Student(_rollNo, _name, _marks));
    }

    // -------------------------
    // FUNCTION to get total number of students
    // -------------------------
    function totalStudents() public view returns (uint) {
        return students.length;
    }

    // -------------------------
    // FUNCTION to get details of a specific student by index
    // -------------------------
    function getStudent(uint index) public view returns (uint, string memory, uint) {
        require(index < students.length, "Invalid index");
        Student memory s = students[index];
        return (s.rollNo, s.name, s.marks);
    }

    // -------------------------
    // RECEIVE function: triggers when Ether is sent without data
    // -------------------------
    receive() external payable {
        emit Received(msg.sender, msg.value, "Ether received via receive()");
    }

    // -------------------------
    // FALLBACK function: triggers when non-existent function is called or Ether is sent with data
    // -------------------------
    fallback() external payable {
        emit Received(msg.sender, msg.value, "Ether received via fallback()");
    }

    // -------------------------
    // FUNCTION to check contract balance
    // -------------------------
    function getBalance() public view returns (uint) {
        return address(this).balance;
    }
}
