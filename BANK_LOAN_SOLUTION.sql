/*A. BANK LOAN REPORT | SUMMARY
1. KPI’s:
1) Number of Applications*/
-- a) Total Loan Applications
SELECT COUNT(*) AS Total_Loan_Applications FROM financial_loan;

-- b) MTD Loan Applications(Month-To-Date i.e. Current Month)
SELECT COUNT(*) AS Total_Loan_Applications FROM financial_loan
WHERE MONTH(issue_date) = MONTH(current_date());

-- c) PMTD Loan Applications(Previous Month)
SELECT COUNT(*) AS Total_Loan_Applications FROM financial_loan
WHERE MONTH(issue_date) = MONTH(current_date())-1;

-- 2) Funded Amount (Total Loan Amount approved)
-- a) Total Funded Amount
SELECT SUM(loan_amount) AS Total_Funded_Amount FROM financial_loan;

-- b) MTD Total Funded Amount
SELECT SUM(loan_amount) AS Total_Funded_Amount FROM financial_loan
WHERE MONTH(issue_date) = MONTH(current_date());

-- c) PMTD Total Funded Amount
SELECT SUM(loan_amount) AS Total_Funded_Amount FROM financial_loan
WHERE MONTH(issue_date) = MONTH(current_date())-1;

-- 3) Amount Received(Loan Amount paid)
-- a) Total Amount Received
SELECT SUM(loan_amount) AS Total_Amount_Received FROM financial_loan;

-- b) MTD Total Amount Received
SELECT SUM(loan_amount) AS MTD_Total_Amount_Received FROM financial_loan
WHERE MONTH(issue_date) = MONTH(current_date());

-- c) PMTD Total Amount Received
SELECT SUM(loan_amount) AS MTD_Total_Amount_Received FROM financial_loan
WHERE MONTH(issue_date) = MONTH(current_date())-1;

-- 4) Interest Rate
-- a) Average Interest Rateint_rate
SELECT AVG( int_rate) AS Average_Interest_Rateint_rate FROM financial_loan;

-- b) MTD Average Interest
SELECT AVG( int_rate) AS  MTD_Average_Interest FROM financial_loan
WHERE MONTH(issue_date) = MONTH(current_date());

-- c) PMTD Average Interest
SELECT AVG( int_rate) AS PMTD_Average_Interest  FROM financial_loan
WHERE MONTH(issue_date) = MONTH(current_date())-1;


-- 5) DTI (Debt to Income ratio)
-- a) Avg DTI
SELECT ROUND(AVG(dti),2) AS Avg_DTI FROM financial_loan;

-- b) MTD Avg DTI
SELECT ROUND(AVG(dti),2) AS MTD_Avg_DTI FROM financial_loan
WHERE MONTH(issue_date) = MONTH(current_date());

-- c) PMTD Avg DTI
SELECT ROUND(AVG(dti),2) AS PMTD_Avg_DTI FROM financial_loan
WHERE MONTH(issue_date) = MONTH(current_date())-1;

/*2. GOOD LOAN ISSUED
1. Good Loan Percentage*/
	SELECT ( SELECT COUNT(id) AS 'GOOD LOAN' FROM financial_loan
    WHERE loan_status ="FULLY PAID" OR loan_status="CURRENT") / 
    (SELECT COUNT(id) FROM financial_loan) * 100 AS percentage;
-- 2. Good Loan Applications
SELECT COUNT(id) FROM financial_loan
WHERE loan_status ="FULLY PAID" OR loan_status = "CURRENT";


-- 3. Good Loan Funded Amount
SELECT SUM(loan_amount) AS 'Funded Amount' FROM financial_loan
WHERE loan_status ="FULLY PAID" OR loan_status = "CURRENT";

-- 4. Good Loan Amount Received
SELECT SUM(total_payment) AS 'Funded Amount' FROM financial_loan
WHERE loan_status ="FULLY PAID" OR loan_status = "CURRENT";

/* 3. BAD LOAN ISSUED
1. Bad Loan Percentage */
SELECT ( SELECT COUNT(id) AS 'BAD LOAN PERCENTAGE' FROM financial_loan
    WHERE loan_status ="CHARGED OFF") / 
    (SELECT COUNT(id) FROM financial_loan) * 100 AS BAD_LOAN_PERCENTAGE;
 
SELECT *FROM financial_loan;
-- 2. Bad Loan Applications
SELECT COUNT(id) FROM financial_loan
WHERE loan_status ="Charged Off";


-- 3. Bad Loan Funded Amount
SELECT SUM(loan_amount) FROM financial_loan
WHERE loan_status ="Charged Off";

SELECT * from financial_loan;

-- 4. Bad Loan Amount Received
SELECT SUM(total_payment) FROM financial_loan
WHERE loan_status ="CHARGED OFF";

/*4. LOAN STATUS
1. Complete Loan Status Summary*/
SELECT loan_status,
COUNT(id) AS 'TOTAL_LOANS',
SUM(loan_amount) AS 'FUNDED AMOUNT',
SUM(total_payment) AS 'AMOUNT RECEIVED',
ROUND(AVG(dti),2) AS 'AVERAGE_DTI',
ROUND(AVG(int_rate),2) AS 'AVERAGE_INTEREST_RATE'
FROM financial_loan
GROUP BY loan_status;

-- 2. MTD Loan Status Summary
SELECT 
	COUNT(id) AS 'TOTAL_LOANS',
	SUM(loan_amount) AS 'FUNDED AMOUNT',
	SUM(total_payment) AS 'AMOUNT RECEIVED',
	ROUND(AVG(dti),2) AS 'AVERAGE_DTI',
	ROUND(AVG(int_rate),2) AS 'AVERAGE_INTEREST_RATE'
FROM financial_loan
WHERE MONTH(issue_date) = MONTH(current_date());

/*B. BANK LOAN REPORT | OVERVIEW
Showcase total number of applications, total loan amount and total amount received for the
following parameters.
a. MONTH  */
SELECT 
MONTH(issue_date) AS `month number`,
MONTHNAME(issue_date) AS `MONTH`,
COUNT(id) AS `MONTH_WISE_TOTAL_LOANS`,
SUM(loan_amount) AS `MONTH_WISE_FUNDED_AMOUNT`,
SUM(total_payment) AS `MONTH_WISE_AMOUNT_RECEIVED`
FROM financial_loan
GROUP BY `MONTH` ,`month number`
ORDER BY `month number`;


-- B. STATE
SELECT address_state,
COUNT(id) AS `STATE_WISE_TOTAL_NO_LOANS`,
SUM(loan_amount) AS `STATE_WISE_FUNDED_AMOUNT`,
SUM(total_payment) AS `STATE_WISE_AMOUNT_RECEIVED`
FROM financial_loan
GROUP BY address_state;

-- c. TERM
SELECT term,
COUNT(id) AS `TERM_WISE_TOTAL_NO_LOANS`,
SUM(loan_amount) AS `TERM_WISE_FUNDED_AMOUNT`,
SUM(total_payment) AS `TERM_WISE_AMOUNT_RECEIVED`
FROM financial_loan
GROUP BY term;


-- d. EMPLOYEE LENGTH
SELECT emp_length,
COUNT(id) AS `EMPLOYEE_LEN_WISE_TOTAL_NO_LOANS`,
SUM(loan_amount) AS `EMPLOYEE_LEN_WISE_FUNDED_AMOUNT`,
SUM(total_payment) AS `EMPLOYEE_LEN_WISE_AMOUNT_RECEIVED`
FROM financial_loan
GROUP BY emp_length;

-- e. PURPOSE

SELECT purpose,
COUNT(id) AS `purpose_WISE_TOTAL_NO_LOANS`,
SUM(loan_amount) AS `purpose_WISE_FUNDED_AMOUNT`,
SUM(total_payment) AS `purpose_WISE_AMOUNT_RECEIVED`
FROM financial_loan
GROUP BY purpose;

-- f. HOME OWNERSHIP
SELECT home_ownership,
COUNT(id) AS `home_ownership_WISE_TOTAL_NO_LOANS`,
SUM(loan_amount) AS `home_ownership_WISE_FUNDED_AMOUNT`,
SUM(total_payment) AS `home_ownership_WISE_AMOUNT_RECEIVED`
FROM financial_loan
GROUP BY home_ownership;

/*C. Miscellaneous | OVERVIEW
1. MoM Loan Application growth rate*/

WITH `ABC`AS 
(SELECT MONTH(issue_date) AS `month number`,
       MONTHNAME(issue_date) AS `month name`,
		COUNT(id) AS `CURRENT MONTH APPLICATION`
		FROM financial_loan 
GROUP BY `month number`,`month name`
ORDER BY `month number`) 

SELECT `month number`,
`month name`,
  (`CURRENT MONTH APPLICATION` - 
  LAG(`CURRENT MONTH APPLICATION`) -- PREVIOUS MONTH , LEAD - NEXT MONTH 
  OVER( ORDER BY `month number`)) / 
  (`CURRENT MONTH APPLICATION`) * 100 AS `growth rate` 
  FROM `ABC`;   

-- 2)  Mom Loan Amount Disbursed growth rate 
SELECT * FROM financial_loan;

 WITH `MONTHLY LOAN` AS 
 (SELECT MONTH(issue_date) AS `MONTH NUMBER`,
MONTHNAME(issue_date) AS `MONTH NAME`,
SUM(loan_amount) AS `CURRENT MONTH LOAN AMOUNT`
FROM financial_loan
GROUP BY `MONTH NUMBER` , `MONTH NAME`
ORDER BY `MONTH NUMBER`)

SELECT `MONTH NUMBER`,
`MONTH NAME`,
`CURRENT MONTH LOAN AMOUNT`,
ROUND((`CURRENT MONTH LOAN AMOUNT` - LAG(`CURRENT MONTH LOAN AMOUNT`)
OVER(ORDER BY `MONTH NUMBER`))  / 
  (`CURRENT MONTH LOAN AMOUNT`) * 100,2) AS `disbursed growth rate` 
  FROM `MONTHLY LOAN`; 

-- 3) Interest rate for various subgrade and grade loan type

SELECT DISTINCT sub_grade,
grade,
ROUND(AVG(int_rate) OVER (PARTITION BY grade),2) AS `GRADE INTREST RATE`,
ROUND(AVG(int_rate) OVER (PARTITION BY sub_grade),2) AS `SUBGRADE INTREST RATE`
FROM financial_loan ;

