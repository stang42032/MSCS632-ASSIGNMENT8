/* 
-----------------------------------------
 Family Tree Program
 Author: [Your Name]
 Description:
   This Prolog program defines a simple family tree and 
   demonstrates logical inference using relationships such as 
   parent, grandparent, sibling, cousin, and recursive descendants.
-----------------------------------------
*/

/* ---------- 1. Basic Facts ---------- */

% Gender
male(john).
male(paul).
male(david).
male(james).
male(alex).
male(michael).

female(mary).
female(lisa).
female(susan).
female(anna).
female(sophia).

% Parent relationships
parent(john, paul).
parent(john, lisa).
parent(mary, paul).
parent(mary, lisa).

parent(paul, david).
parent(paul, anna).
parent(susan, david).
parent(susan, anna).

parent(lisa, alex).
parent(lisa, sophia).
parent(james, alex).
parent(james, sophia).

parent(david, michael).
parent(anna, michael).


/* ---------- 2. Derived Relationships (Rules) ---------- */

% Rule: X is a father of Y if X is male and X is a parent of Y
father(X, Y) :-
    male(X),
    parent(X, Y).

% Rule: X is a mother of Y if X is female and X is a parent of Y
mother(X, Y) :-
    female(X),
    parent(X, Y).

% Rule: X is a grandparent of Y if X is a parent of Z and Z is a parent of Y
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% Rule: X and Y are siblings if they share at least one parent and are not the same person
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% Rule: X and Y are cousins if their parents are siblings
cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

/* ---------- 3. Logical Inference Queries ---------- */

% Who are the children of a person?
child(X, Y) :-
    parent(Y, X).

% Find all siblings of a person
siblings_of(Person, Sibling) :-
    sibling(Person, Sibling).

% Check if two people are cousins
are_cousins(X, Y) :-
    cousin(X, Y).

/* ---------- 4. Recursive Logic ---------- */

% X is a descendant of Y if Y is a parent of X
descendant(X, Y) :-
    parent(Y, X).

% Recursive case: X is a descendant of Y if Y is an ancestor of someone who is a parent of X
descendant(X, Y) :-
    parent(Z, X),
    descendant(Z, Y).

/* ---------- 5. Example Queries ----------
?- parent(john, paul).
?- grandparent(john, david).
?- sibling(paul, lisa).
?- cousin(david, alex).
?- child(X, john).
?- siblings_of(lisa, S).
?- are_cousins(anna, alex).
?- descendant(michael, john).
----------------------------------------- */
