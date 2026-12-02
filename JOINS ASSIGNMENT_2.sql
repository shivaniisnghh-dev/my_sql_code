drop database if exists join_practice;
CREATE DATABASE join_practice;
USE join_practice;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2),
    manager_id INT,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id),
    FOREIGN KEY (manager_id)
        REFERENCES employees(employee_id)
);

INSERT INTO departments (department_id, department_name, location) VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees
(employee_id, employee_name, department_id, salary, manager_id)
VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

-- 01. HR wants employees who belong to a department. Display their names and department names.
select e.employee_name , d.department_name
from employees e
join departments d
on e.department_id = d.department_id;

-- 02. HR wants every employee, including those without a department.
select employee_name , department_name
from employees as e
left join departments as d
on e.department_id = d.department_id;

-- 03. Management wants every department, including empty departments, with employee names.
select e.employee_name , d.department_name
from employees as e
right join departments as d
on e.department_id = d.department_id;

-- 04. Find employees who have not been assigned any department.
select *
from employees
where department_id is null;

-- 05. Find departments that have no employees.
select department_name
from employees as e
left join departments as d
on e.department_id = d.department_id
where e.employee_id is null;

-- 06. Find employees working in Noida-based departments.
select e.employee_name , d.location
from employees as e
left join departments as d
on e.department_id = d.department_id
where location = 'noida';
select * from employees;
select * from departments;


-- 07. Find IT employees earning more than 55,000.
select e.employee_name , e.salary , d.department_name
from employees as e
left join departments as d
on e.department_id = d.department_id
where d.department_name = 'it' and e.salary > 55000;


-- 08. Show employee names, department names and salaries, highest salary first.
select employee_name , department_name , salary
from employees as e
left join departments as d
on e.department_id = d.department_id
order by salary desc;

-- 09. Display every possible employee-department pairing for a planning exercise.
select e.employee_name , d.department_name
from employees AS e
cross join departments as d;

-- 10. Show all employees and departments, including unmatched records on both sides.
 select e.employee_name ,
         d.department_name
         from employees as e
         left join departments as d
         on e.department_id = d.department_id
         
         union
         
         select e.employee_name ,
         d.department_name
         from employees as e
         right join departments as d
         on e.department_id = d.department_id;
         
         
-- 11. Count employees in each department, including empty departments.
select count(e.employee_id) as total_employees , d.department_name
    from employees as e
right join departments as d
on e.department_id = d.department_id
group by d.department_name;


-- 12. Calculate each department’s total salary expense, showing zero for empty departments.
select sum(e.salary) as total_salary , d.department_name
from employees as e
right join departments as d
on e.department_id = d.department_id 
group by department_name;

-- 13. Find departments with at least two employees.
select count(e.department_id) as total_employees , d.department_name
from employees as e
left join departments as d
on e.department_id = d.department_id
group by d.department_id
having total_employees >= 2;

-- 14. Find the average salary for each department with employees.
select avg(e.salary) as avg_salary , d.department_name
from employees as e 
left join departments as d
on e.department_id = d.department_id
group by d.department_name;

select * from departments;
-- 15. Find the highest-paid employee(s) in each department, including ties.
select e.employee_name,
        e.salary, 
        d.department_name
from employees as e
join departments as d
on e.department_id = d.department_id
where e.salary = (select max(e2.salary)
                        from employees as e2
                         where e2.department_id = d.department_id);
                         


-- 16. Find employees earning more than their department average.
select e.employee_name ,
        e.salary,
        d.department_name
        from employees as e
        join departments as d
        on  e.department_id = d.department_id
        where e.salary > (select avg(e2.salary) 
                                from employees as e2
                                where e2.department_id = d.department_id);

select * from employees;
-- 17. Display every employee with their manager name, including employees without a manager.
select e.employee_name as employee,
		m.employee_name as manager
        from employees as e
        left join employees as m
        on e.manager_id = m.employee_id;
	
-- 18. Find pairs of employees working in the same department without duplicate or reversed pairs.
SELECT
    e1.employee_name AS employee1,
    e2.employee_name AS employee2,
    e1.department_id
FROM employees e1
JOIN employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id < e2.employee_id;

-- 19. Show all departments and only employees earning over 50,000, retaining departments with no qualifying employee.
select e.employee_name ,
        d.department_name,
        e.salary
        from employees as e
        left join departments as d
        on  d.department_id = e.department_id
        and e.salary > 50000;
        
SELECT d.department_name,
       e.employee_name,
       e.salary
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
   AND e.salary > 50000;

-- 20. Find managers with at least two direct reports. 
SELECT m.employee_id,
       m.employee_name AS manager_name,
       COUNT(e.employee_id) AS direct_reports
FROM employees m
JOIN employees e
    ON m.employee_id = e.manager_id
GROUP BY m.employee_id, m.employee_name
HAVING COUNT(e.employee_id) >= 2;