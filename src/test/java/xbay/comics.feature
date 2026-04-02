Feature: Search silver and golden age comics on ebay
  Background:
    * def delay10 = '10000'
    * def delay15 = '15000'
    * def delay20 = '20000'

    * configure driver = { type: 'chromedriver', showDriverLog: true, executable: 'C:\\browserDrivers\\chromedriver.exe', webDriverSession: { capabilities: { acceptInsecureCerts: true } } }
    * def silverGold = 'https://www.ebay.com/sch/i.html?_nkw=comic&_sacat=0&_from=R40&LH_BIN=1&_sop=10&rt=nc&LH_PrefLoc=1&Era=Golden%2520Age%2520%25281938%252D55%2529%7CSilver%2520Age%2520%25281956%252D69%2529&_oaa=1&_dcat=259104'
    * def bronzeSilverGold = 'https://www.ebay.com/sch/i.html?_nkw=comic&_sacat=0&_from=R40&LH_BIN=1&_sop=10&Era=Golden%2520Age%2520%25281938%252D55%2529%7CSilver%2520Age%2520%25281956%252D69%2529%7CBronze%2520Age%2520%25281970%252D83%2529&_dcat=259104&rt=nc&LH_PrefLoc=1'
  Scenario: Search for silver and golden age comics - Looped
    Given driver bronzeSilverGold
    * delay(1000)
    * def numOfLoops = 25
    * def runLoop =
      """
      function(numOfLoops) {
        for(var i = 0; i < numOfLoops; i++) {
          delay(500);
          driver.fullscreen();
          driver.script("document.body.style.zoom='85%'");
          delay(1000);
          driver.script("window.scrollBy(0, 480)");
          delay(15000);
          driver.script("window.scrollTo(0, 0)");
          driver.refresh();
        }
      }
      """
    * runLoop(numOfLoops)

    # kill all chromedriver processes after loop is done to prevent memory leaks and too many processes running
    * print 'Ending all ChromeDriver processes...'
    * def result = karate.exec('taskkill /F /IM chromedriver.exe')
    * print 'All ChromeDriver processes ended.'

  Scenario: Search for bronze and silver amazing spiderman comics - Looped
    Given driver 'https://www.ebay.com/sch/i.html?_nkw=amazing+spiderman+&_sacat=0&_from=R40&LH_BIN=1&rt=nc&_dcat=259104&Era=Bronze%2520Age%2520%25281970%252D83%2529%7CSilver%2520Age%2520%25281956%252D69%2529%7CSilver520Age520528195652D69529CBronze520Age520528197052D83529'
    * delay(1000)
    * def numOfLoops = 25
    * def runLoop =
      """
      function(numOfLoops) {
        for(var i = 0; i < numOfLoops; i++) {
          delay(500);
          driver.fullscreen();
          driver.script("document.body.style.zoom='75%'");
          delay(1000);
          driver.script("window.scrollBy(0, 480)");
          delay(10000);
          driver.script("window.scrollTo(0, 0)");
          driver.refresh();
        }
      }
      """
    * runLoop(numOfLoops)

    # kill all chromedriver processes after loop is done to prevent memory leaks and too many processes running
    * print 'Ending all ChromeDriver processes...'
    * def result = karate.exec('taskkill /F /IM chromedriver.exe')
    * print 'All ChromeDriver processes ended.'
  # MVN CLEAN


  Scenario: empty loop to test killing chromedriver processes
    * print 'Ending all ChromeDriver processes...'
    * def result = karate.exec('taskkill /F /IM chromedriver.exe')
    * print 'All ChromeDriver processes ended.'
  #MVN CLEAN


