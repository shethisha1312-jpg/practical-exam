create database Schemaa;
use Schemaa;



create table depatment(
department_id int primary key,
department_name varchar(30));

create table students(
student_id int primary key ,
name varchar(30),
dob date ,
gender varchar(10),
email varchar(40),
phone_number varchar(15),
address varchar(50),
admission_date date , 
department_id int, 
foreign key (department_id ) references depatment(department_id));


create table faculty(
faculty_id int primary key,
name varchar(30),
email varchar(30),
phone_number varchar(15),
department_id int ,
foreign key (department_id) references depatment(department_id));


create table courses(
course_id int primary key,
course_name varchar(30),
faculty_id int,
foreign key (faculty_id) references faculty(faculty_id));


create table enrollments(
enrollment_id int primary key,
student_id int,
course_id int,
enrollment_date date,
foreign key (student_id) references students(student_id),
foreign key (course_id) references courses(course_id));


create table attendance(
attendance_id int primary key,
student_id int,
course_id int,
attendance_date date,
status varchar(20),
foreign key (student_id) references students(student_id),
foreign key (course_id) references courses(course_id));


create table grades(
grade_id int primary key,
student_id int,
course_id int,
marks_obtained decimal(10,2),
grade varchar(1),
foreign key (student_id) references students(student_id),
foreign key (course_id) references courses(course_id));


insert into depatment values(1,'karan');
insert into depatment values(2,'raj');
insert into depatment values(3,'milen');
insert into depatment values(4,'charmi');
insert into depatment values(5,'jay');
insert into depatment values(6,'lela');


insert into  students values (101,'isha','2005-12-13','female','isha1312@gmail.com',7041109991,'Ahmedabad','2025-05-12',5);
insert into  students values (102,'prathna','2003-11-10','female','prathna1256@gmail.com',1578423697,'rajkot','2025-03-20',3);
insert into  students values (103,'parth','2002-05-05','male','parth1111@gmail.com',1452367542,'Ahmedabad','2024-03-11',2);
insert into  students values (104,'harsh','2005-08-13','male','harsh9999@gmail.com',7990254171,'bhavnager','2026-04-19',1);
insert into  students values (105,'karan','2002-05-21','male','karan4442@gmail.com',7548963215,'bhavnager','2024-02-10',4);
insert into  students values (106,'vatsal','2003-08-14','male','vatsal1112@gmail.com',4582369754,'rajkot','2024-11-13',6);

insert into faculty values(11,'arpit','arpit11@gmail.com',1452369875,4);
insert into faculty values(12,'priya','priya011@gmail.com',8541236542,3);
insert into faculty values(13,'jaimin','jaimin911@gmail.com',4852136987,2);
insert into faculty values(14,'gopal','gopal88@gmail.com',4521369856,2);
insert into faculty values(15,'rita','rita75@gmail.com',4523655698,3);
insert into faculty values(16,'parthiv','parthiv9@gmail.com',4857255968,1);



insert into courses values(111,'AI',11);
insert into courses values(222,'Data science',16);
insert into courses values(333,'data analsys',14);
insert into courses values(444,'Data science',16);
insert into courses values(555,'AI',11);
insert into courses values(666,'design',12);



INSERT INTO enrollments VALUES
(1001, 101, 222, '2025-05-15'),
(1002, 101, 333, '2025-03-22'),
(1003, 103,555, '2024-03-15'),
(1004, 103, 666, '2026-04-22'),
(1005, 105, 333, '2024-02-15'),
(1006, 106, 111, '2024-11-15');

select * from enrollments;



INSERT INTO attendance VALUES
(11111, 101, 111, '2025-05-16', 'Present'),
(22222, 102, 222, '2025-03-23', 'Absent'),
(33333, 103, 333, '2024-03-16', 'Present'),
(44444, 104, 444, '2026-04-23', 'Present'),
(55555, 105, 555, '2024-02-16', 'Absent'),
(66666, 106, 666, '2024-11-16', 'Present');

select * from attendance;
INSERT INTO grades VALUES
(1201, 101, 111, 85.50, 'A'),
(1202, 102, 222, 78.00, 'B'),
(1203, 103, 333, 92.50, 'A'),
(1204, 104, 444, 65.00, 'C'),
(1205, 105, 555, 88.00, 'A'),
(1206, 106, 666, 72.50, 'B');

select * from grades;


-- ==========================================================================================
-- 1) - querry CRUD operation 

insert into students values(107,'nirav','2001-09-24','male','nirav99@gmail.com',4578236985,'surendranager','2021-12-03',3);
insert into faculty values(17,'nimesh','nimesh12@gmail.com',1524369856,3);
insert into courses values(777,'AI',12);
insert into enrollments values(1007,105,444,'2025-05-12');

update students set phone_number =2365478584 where student_id = 105;

delete from students where student_id = 109;

-- ===========================================================================================
-- 2) - querry clauses (where , having , limite)
-- get student enrolled data science 

select  s.* from  students s inner join  depatment d ON s.department_id = d.department_id WHERE d.department_name = 'computer science';

select  s.student_id, s.name, g.marks_obtained, g.grade from  students s inner join grades g on  s.student_id = g.student_id order by g.marks_obtained desc limit 10;

select  
    s.student_id,
    s.name,
    (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(a.attendance_id)) as attendance_percentage from  students s inner join attendance a on s.student_id = a.student_id group by  s.student_id, s.name having attendance_percentage < 75;
-- ============================================================================================
-- 4) sorting & group by

select
    d.department_id,
    d.department_name,
    COUNT(s.student_id) as total_students from  depatment d left join students s on  d.department_id = s.department_id group by d.department_id, d.department_name;

select 
    d.department_id,
    d.department_name,
    COUNT(s.student_id) AS total_students from depatment d left join  students s on  d.department_id = s.department_id group by d.department_id, d.department_name;
    
    SELECT 
    c.course_id,
    c.course_name,
    AVG(g.marks_obtained) AS average_marks
FROM courses c
INNER JOIN grades g
ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;

-- ========================================================================

-- 5) queery aggrigation 

select 
    s.student_id,
    s.name,
    avg(case 
        when a.status = 'Present' then 100
        else 0
    end) as average_attendance from students s inner join attendance a on s.student_id = a.student_id group by s.student_id, s.name;

select
    c.course_id,
    c.course_name,
    MAX(g.marks_obtained) as highest_marks,
    MIN(g.marks_obtained) as lowest_marks from courses c inner join  grades g on  c.course_id = g.course_id group by c.course_id, c.course_name;
    
    select 
    d.department_id,
    d.department_name,
    COUNT(s.student_id) as total_students from depatment d left join  students s on d.department_id = s.department_id group by  d.department_id, d.department_name;
    
    