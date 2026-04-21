create database ss6btth1;
use ss6btth1;
create table departments(
deptId int primary key auto_increment,
deptName varchar(50) not null
);
create table employees(
empId int primary key,
empName varchar(50) not null,
deptId int,
foreign key (deptId) references departments(deptId)
);
insert into departments(deptName)
values
('IT'),
('Sales'),
('Marketing');
insert into employees (empId,empName,deptId)
values
(101,'Nguyễn Văn Tuấn',1),
(102,'Trần Mai Phương',1),
(103,'Lê Quốc Bảo',null);

select * from departments as d inner join employees as e
on d.deptId = e.deptId;

select * from departments as d left join employees as e
on d.deptID = e.deptId;

select * from departments as d right join employees as e
on d.deptID = e.deptId;
