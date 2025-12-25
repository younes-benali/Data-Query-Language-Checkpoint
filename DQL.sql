--QU1 --
SELECT 
    E.Name,
    COUNT(EP.Project_Num_P) AS Total_Projects
FROM Employee E
JOIN Employee_Project EP 
    ON E.Num_E = EP.Employee_Num_E
GROUP BY 
    E.Num_E, E.Name
HAVING 
    COUNT(EP.Project_Num_P) > 1;


--QU2-- 

SELECT 
      label,
      Manager_Name,
      p.title
FROM Department d  
INNER JOIN Project  p  
ON  d.Num_S = p.Department_Num_S


--QU3--
SELECT 
      Name,
      Role,
      p.Title

FROM Employee e

JOIN Employee_Project ep
ON e.Num_E = ep.Employee_Num_E 
JOIN Project p
ON e.Department_Num_S = p.Department_Num_S
WHERE Title='Website Redesign'


--QU4--
SELECT 
      Label,
      Manager_Name,
      COUNT(E.Num_E) as Employee_numbber

FROM Department d

INNER JOIN Employee e ON
d.Num_S = e.Department_Num_S

GROUP BY Label,
      Manager_Name
ORDER BY  Employee_numbber DESC

--QU5--
SELECT 
      Name,
      Salary,
      d.Label 

FROM Employee e
JOIN Department d ON e.Department_Num_S = d.Num_S
WHERE Salary > 60000

--QU6--
SELECT 
      Title,
      COUNT(ep.Employee_Num_E) as Employees_Assigned_Number  

FROM Project p
LEFT JOIN  Employee_Project ep 
ON p.Num_P = ep.Project_Num_P

GROUP BY Title
ORDER BY Employees_Assigned_Number 

--QU7--
SELECT 
    p.Title AS Project_Title,
    e.Name  AS Employee_Name,
    Role

FROM Employee_Project ep

INNER JOIN Employee e 
ON ep.Employee_Num_E = e.Num_E

INNER JOIN Project p
ON EP.Project_Num_P = p.Num_P


--QU8--
SELECT 
      Label,
      Manager_Name,
      SUM(e.Salary) Total_Salary



FROM  Department d
LEFT JOIN Employee e
ON d.Num_S = e.Department_Num_S
GROUP BY Label,
         Manager_Name