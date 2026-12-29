@qtype @qtype_ddwtos @_switch_window
Feature: Preview a drag-drop into text question
  As a teacher
  In order to check my drag-drop into text questions will work for students
  I need to preview them

  Background:
    Given the following "users" exist:
      | username |
      | teacher  |
    And the following "courses" exist:
      | fullname | shortname | category |
      | Course 1 | C1        | 0        |
    And the following "course enrolments" exist:
      | user    | course | role           |
      | teacher | C1     | editingteacher |
    And the following "question categories" exist:
      | contextlevel | reference | name           |
      | Course       | C1        | Test questions |
    And the following "questions" exist:
      | questioncategory | qtype  | name                     | template |
      | Test questions   | ddwtos | Drag to text             | fox      |
      | Test questions   | ddwtos | Drag to text infinite    | infinite |
      | Test questions   | ddwtos | Drag to mathjax equation | mathjax  |

  @javascript @_bug_phantomjs
  Scenario: Preview a question using the mouse.
    When I am on the "Drag to text" "core_question > preview" page logged in as teacher
    And I should see "quick" in the home area of drag and drop into text question
    And I should see "slow" in the home area of drag and drop into text question
    And I drag "quick" to space "1" in the drag and drop into text question
    And I drag "fox" to space "2" in the drag and drop into text question
    And I drag "assiduous" to space "3" in the drag and drop into text question
    And I drag "slow" to placed drag "1" in the drag and drop into text question
    And I should see "quick" in the home area of drag and drop into text question
    And I drag "quick" to placed drag "1" in the drag and drop into text question
    And I should see "slow" in the home area of drag and drop into text question
    And I press "Submit and finish"
    Then the state of "The" question is shown as "Partially correct"
    And I should see "Mark 0.67 out of 1.00"

  @javascript
  Scenario: Preview a question using the keyboard & submit incomplete.
    When I am on the "Drag to text" "core_question > preview" page logged in as teacher
    And I type " " into space "1" in the drag and drop onto image question
    And I type "   " into space "2" in the drag and drop onto image question
    And I type " " into space "3" in the drag and drop onto image question
    And I press "Save"
    Then the state of "The" question is shown as "Incomplete answer"
    And I should see "Please put an answer in each box."

  @javascript
  Scenario: Preview a question using the keyboard.
    When I am on the "Drag to text" "core_question > preview" page logged in as teacher
    And I type "  " into space "1" in the drag and drop onto image question
    And I type "  " into space "2" in the drag and drop onto image question
    And I type "  " into space "3" in the drag and drop onto image question
    And I press "Submit and finish"
    Then the state of "The" question is shown as "Incorrect"
    And I should see "Mark 0.00 out of 1.00"

  @javascript
  Scenario: Spaces and the choices placed in them are announced to screen readers.
    Given I am on the "Drag to text" "core_question > preview" page logged in as teacher
    When I type " " into space "1" in the drag and drop onto image question
    Then the "role" attribute of ".que.ddwtos .drop.place2" "css_element" should contain "spinbutton"
    And the "aria-valuetext" attribute of ".que.ddwtos .drop.place2" "css_element" should contain "empty"
    And the "role" attribute of ".que.ddwtos .draghome.inplace1" "css_element" should contain "spinbutton"
    And the "aria-label" attribute of ".que.ddwtos .draghome.inplace1" "css_element" should contain "Blank 1"
    And the "aria-valuetext" attribute of ".que.ddwtos .draghome.inplace1" "css_element" should contain "option: quick"
    And the "aria-describedby" attribute of ".que.ddwtos .drop.place2" "css_element" should contain "instructions"
    And the "aria-describedby" attribute of ".que.ddwtos .draghome.inplace1" "css_element" should not be set
    And ".que.ddwtos .draggrouphomes1 [role='spinbutton']" "css_element" should not exist

  @javascript
  Scenario: Pressing Escape on an empty space does not stop the keyboard working.
    Given I am on the "Drag to text" "core_question > preview" page logged in as teacher
    When I click on ".que.ddwtos .drop.place1" "css_element"
    And I press the escape key
    And I press the down key
    Then ".que.ddwtos .draghome.inplace1" "css_element" should exist

  @javascript
  Scenario: Delete and Backspace clear a space.
    Given I am on the "Drag to text" "core_question > preview" page logged in as teacher
    When I type " " into space "1" in the drag and drop onto image question
    And I press the delete key
    And I type " " into space "2" in the drag and drop onto image question
    And I press the backspace key
    Then ".que.ddwtos .draghome.inplace1" "css_element" should not exist
    And ".que.ddwtos .draghome.inplace2" "css_element" should not exist

  @javascript
  Scenario: Spaces are not announced as controls once the question is submitted.
    Given I am on the "Drag to text" "core_question > preview" page logged in as teacher
    And I type " " into space "1" in the drag and drop onto image question
    When I press "Submit and finish"
    Then ".que.ddwtos [role='spinbutton']" "css_element" should not exist

  @javascript
  Scenario: Unlimited choices placed with the keyboard are announced as their own spaces.
    Given I am on the "Drag to text infinite" "core_question > preview" page logged in as teacher
    When I type " " into space "1" in the drag and drop onto image question
    And I type " " into space "2" in the drag and drop onto image question
    Then the "aria-label" attribute of ".que.ddwtos .draghome.inplace1" "css_element" should contain "Blank 1"
    And the "aria-label" attribute of ".que.ddwtos .draghome.inplace2" "css_element" should contain "Blank 2"
    And the "aria-valuetext" attribute of ".que.ddwtos .draghome.inplace2" "css_element" should contain "option: Option1"
    And ".que.ddwtos .draggrouphomes1 [role]" "css_element" should not exist
    And ".que.ddwtos .draggrouphomes1 [aria-valuetext]" "css_element" should not exist

  @javascript
  Scenario: Unlimited choices are announced as their own spaces after the page is reloaded.
    Given I am on the "Drag to text infinite" "core_question > preview" page logged in as teacher
    And I type " " into space "1" in the drag and drop onto image question
    And I type " " into space "2" in the drag and drop onto image question
    When I press "Save"
    Then the "aria-label" attribute of ".que.ddwtos .draghome.inplace1" "css_element" should contain "Blank 1"
    And the "aria-label" attribute of ".que.ddwtos .draghome.inplace2" "css_element" should contain "Blank 2"
    And the "aria-valuetext" attribute of ".que.ddwtos .draghome.inplace2" "css_element" should contain "option: Option1"
    And ".que.ddwtos .draggrouphomes1 [role]" "css_element" should not exist
    And ".que.ddwtos .draggrouphomes1 [aria-valuetext]" "css_element" should not exist

  @javascript
  Scenario: Preview a question that uses strange group numbers using the keyboard.
    Given the following "questions" exist:
      | questioncategory | qtype  | name         | template  |
      | Test questions   | ddwtos | Funny groups | oddgroups |
    When I am on the "Funny groups" "core_question > preview" page logged in as teacher
    And I type " " into space "1" in the drag and drop onto image question
    And I type " " into space "2" in the drag and drop onto image question
    And I type " " into space "3" in the drag and drop onto image question
    And I press "Submit and finish"
    Then the state of "The" question is shown as "Correct"
    And I should see "Mark 1.00 out of 1.00"

  @javascript
  Scenario: Preview a infinite question.
    When I am on the "Drag to text infinite" "core_question > preview" page logged in as teacher
    And I press "Fill in correct responses"
    Then I should see "Option1" in the home area of drag and drop into text question
    And I should see "Option2" in the home area of drag and drop into text question
    And I should see "Option3" in the home area of drag and drop into text question

  @javascript
  Scenario: Preview a drag-drop into text question with mathjax question.
    Given the "mathjaxloader" filter is "on"
    And the "mathjaxloader" filter applies to "content and headings"
    And I am on the "Drag to mathjax equation" "core_question > preview" page logged in as teacher
    And I press "Fill in correct responses"
    When I press "Submit and finish"
    Then ".filter_mathjaxloader_equation" "css_element" should exist in the ".draghome" "css_element"
