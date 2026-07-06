From: "Lucernov" <Lucernov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minion: fails to start with "NoClassDefFoundError: javafx/application/Application"
Date: Mon, 06 Jul 2026 14:33:16 +0000
Message-ID: <538978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538978
X-GitHub-Login: Lucernov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

After the latest system updates, the "minion" program stopped running.

    ~/nixos-config    main  which minion  1 ✘  17:11:57  
/run/current-system/sw/bin/minion
    ~/nixos-config    main  minion  ✔  17:12:22  
WARNING: Unknown module: javafx.graphics specified to --add-exports
WARNING: Unknown module: javafx.graphics specified to --add-exports
WARNING: Unknown module: javafx.graphics specified to --add-opens
Error: Could not find or load main class gg.minion.Minion
Caused by: java.lang.NoClassDefFoundError: javafx/application/Application
    ~/nixos-config    main   1 ✘  17:18:36 

I solved the problem for now by installing the program from Nixos 25.11
nixpkgs-minion-25-11.url = "github:NixOS/nixpkgs/b77b3de8775677f84492abe84635f87b0e153f0f";

### Steps to reproduce

systemPackages = with pkgs; [
 minion
]

### Expected behaviour

A program launch window should open with a prompt for settings

    ~/nixos-config    main  minion                                      ✔  23s   17:23:38  
2026-07-06 17:23:41,320 JavaFX Application Thread DEBUG Apache Log4j Core 2.17.2 initializing configuration XmlConfiguration[location=jar:file:/nix/store/5blcqfhk5f1lcg13kkfdhmn8l318w6bf-minion-3.0.12/share/minion/Minion-jfx.jar!/log4j2.xml]
2026-07-06 17:23:41,321 JavaFX Application Thread DEBUG PluginManager 'Core' found 127 plugins
2026-07-06 17:23:41,322 JavaFX Application Thread DEBUG PluginManager 'Level' found 0 plugins
2026-07-06 17:23:41,324 JavaFX Application Thread DEBUG Building Plugin[name=property, class=org.apache.logging.log4j.core.config.Property].
2026-07-06 17:23:41,330 JavaFX Application Thread DEBUG PluginManager 'TypeConverter' found 26 plugins
2026-07-06 17:23:41,334 JavaFX Application Thread DEBUG createProperty(name="PATTERN", value="%-5level %d [%t] %c:%M(%L): %m%ex%n", value="%-5level %d [%t] %c:%M(%L): %m%ex%n")
2026-07-06 17:23:41,335 JavaFX Application Thread DEBUG Building Plugin[name=properties, class=org.apache.logging.log4j.core.config.PropertiesPlugin].
2026-07-06 17:23:41,336 JavaFX Application Thread DEBUG configureSubstitutor(={PATTERN=%-5level %d [%t] %c:%M(%L): %m%ex%n}, Configuration(MINION))
2026-07-06 17:23:41,337 JavaFX Application Thread DEBUG PluginManager 'Lookup' found 16 plugins
2026-07-06 17:23:41,338 JavaFX Application Thread DEBUG Building Plugin[name=layout, class=org.apache.logging.log4j.core.layout.PatternLayout].
2026-07-06 17:23:41,341 JavaFX Application Thread DEBUG PatternLayout$Builder(pattern="%-5level %d [%t] %c:%M(%L): %m%ex%n", PatternSelector=null, Configuration(MINION), Replace=null, charset="null", alwaysWriteExceptions="null", disableAnsi="null", noConsoleNoAnsi="null", header="null", footer="null")
2026-07-06 17:23:41,342 JavaFX Application Thread DEBUG PluginManager 'Converter' found 45 plugins
2026-07-06 17:23:41,345 JavaFX Application Thread DEBUG Building Plugin[name=appender, class=org.apache.logging.log4j.core.appender.ConsoleAppender].
2026-07-06 17:23:41,350 JavaFX Application Thread DEBUG ConsoleAppender$Builder(target="SYSTEM_OUT", follow="null", direct="null", bufferedIo="null", bufferSize="null", immediateFlush="null", ignoreExceptions="null", PatternLayout(%-5level %d [%t] %c:%M(%L): %m%ex%n), name="STDOUT", Configuration(MINION), Filter=null, ={})
2026-07-06 17:23:41,351 JavaFX Application Thread DEBUG Starting OutputStreamManager SYSTEM_OUT.false.false
2026-07-06 17:23:41,351 JavaFX Application Thread DEBUG Building Plugin[name=layout, class=org.apache.logging.log4j.core.layout.PatternLayout].
2026-07-06 17:23:41,351 JavaFX Application Thread DEBUG PatternLayout$Builder(pattern="%-5level %d [%t] %c:%M(%L): %m%ex%n", PatternSelector=null, Configuration(MINION), Replace=null, charset="null", alwaysWriteExceptions="null", disableAnsi="null", noConsoleNoAnsi="null", header="null", footer="null")
2026-07-06 17:23:41,352 JavaFX Application Thread DEBUG Building Plugin[name=appender, class=org.apache.logging.log4j.core.appender.FileAppender].
2026-07-06 17:23:41,353 JavaFX Application Thread DEBUG FileAppender$Builder(fileName="/home/lucerno/.minion/minion.log", append="null", locking="null", advertise="null", advertiseUri="null", createOnDemand="null", filePermissions="null", fileOwner="null", fileGroup="null", bufferedIo="null", bufferSize="null", immediateFlush="null", ignoreExceptions="null", PatternLayout(%-5level %d [%t] %c:%M(%L): %m%ex%n), name="MinionLog", Configuration(MINION), Filter=null, ={})
2026-07-06 17:23:41,354 JavaFX Application Thread DEBUG Starting FileManager /home/lucerno/.minion/minion.log
2026-07-06 17:23:41,354 JavaFX Application Thread DEBUG Building Plugin[name=appenders, class=org.apache.logging.log4j.core.config.AppendersPlugin].
2026-07-06 17:23:41,354 JavaFX Application Thread DEBUG createAppenders(={STDOUT, MinionLog})
2026-07-06 17:23:41,355 JavaFX Application Thread DEBUG Building Plugin[name=AppenderRef, class=org.apache.logging.log4j.core.config.AppenderRef].
2026-07-06 17:23:41,355 JavaFX Application Thread DEBUG createAppenderRef(ref="STDOUT", level="null", Filter=null)
2026-07-06 17:23:41,356 JavaFX Application Thread DEBUG Building Plugin[name=AppenderRef, class=org.apache.logging.log4j.core.config.AppenderRef].
2026-07-06 17:23:41,356 JavaFX Application Thread DEBUG createAppenderRef(ref="MinionLog", level="null", Filter=null)
2026-07-06 17:23:41,356 JavaFX Application Thread DEBUG Building Plugin[name=logger, class=org.apache.logging.log4j.core.config.LoggerConfig].
2026-07-06 17:23:41,358 JavaFX Application Thread DEBUG LoggerConfig$Builder(additivity="false", level="DEBUG", levelAndRefs="null", name="gg.minion", includeLocation="null", ={STDOUT, MinionLog}, ={}, Configuration(MINION), Filter=null)
2026-07-06 17:23:41,359 JavaFX Application Thread DEBUG Building Plugin[name=loggers, class=org.apache.logging.log4j.core.config.LoggersPlugin].
2026-07-06 17:23:41,359 JavaFX Application Thread DEBUG createLoggers(={gg.minion})
2026-07-06 17:23:41,359 JavaFX Application Thread WARN No Root logger was configured, creating default ERROR-level Root logger with Console appender
2026-07-06 17:23:41,359 JavaFX Application Thread DEBUG Starting OutputStreamManager SYSTEM_OUT.false.false-2
2026-07-06 17:23:41,360 JavaFX Application Thread DEBUG Configuration XmlConfiguration[location=jar:file:/nix/store/5blcqfhk5f1lcg13kkfdhmn8l318w6bf-minion-3.0.12/share/minion/Minion-jfx.jar!/log4j2.xml] initialized
2026-07-06 17:23:41,360 JavaFX Application Thread DEBUG Starting configuration XmlConfiguration[location=jar:file:/nix/store/5blcqfhk5f1lcg13kkfdhmn8l318w6bf-minion-3.0.12/share/minion/Minion-jfx.jar!/log4j2.xml]
2026-07-06 17:23:41,360 JavaFX Application Thread DEBUG Started configuration XmlConfiguration[location=jar:file:/nix/store/5blcqfhk5f1lcg13kkfdhmn8l318w6bf-minion-3.0.12/share/minion/Minion-jfx.jar!/log4j2.xml] OK.
2026-07-06 17:23:41,360 JavaFX Application Thread DEBUG Shutting down OutputStreamManager SYSTEM_OUT.false.false-1
2026-07-06 17:23:41,361 JavaFX Application Thread DEBUG OutputStream closed
2026-07-06 17:23:41,361 JavaFX Application Thread DEBUG Shut down OutputStreamManager SYSTEM_OUT.false.false-1, all resources released: true
2026-07-06 17:23:41,361 JavaFX Application Thread DEBUG Appender DefaultConsole-1 stopped with status true
2026-07-06 17:23:41,361 JavaFX Application Thread DEBUG Stopped org.apache.logging.log4j.core.config.DefaultConfiguration@75ab067f OK
2026-07-06 17:23:41,429 JavaFX Application Thread DEBUG Registering MBean org.apache.logging.log4j2:type=c387f44
2026-07-06 17:23:41,431 JavaFX Application Thread DEBUG Registering MBean org.apache.logging.log4j2:type=c387f44,component=StatusLogger
2026-07-06 17:23:41,431 JavaFX Application Thread DEBUG Registering MBean org.apache.logging.log4j2:type=c387f44,component=ContextSelector
2026-07-06 17:23:41,432 JavaFX Application Thread DEBUG Registering MBean org.apache.logging.log4j2:type=c387f44,component=Loggers,name=gg.minion
2026-07-06 17:23:41,432 JavaFX Application Thread DEBUG Registering MBean org.apache.logging.log4j2:type=c387f44,component=Appenders,name=DefaultConsole-2
2026-07-06 17:23:41,433 JavaFX Application Thread DEBUG Registering MBean org.apache.logging.log4j2:type=c387f44,component=Appenders,name=STDOUT
2026-07-06 17:23:41,433 JavaFX Application Thread DEBUG Registering MBean org.apache.logging.log4j2:type=c387f44,component=Appenders,name=MinionLog
2026-07-06 17:23:41,433 JavaFX Application Thread DEBUG org.apache.logging.log4j.core.util.SystemClock supports precise timestamps.
2026-07-06 17:23:41,434 JavaFX Application Thread DEBUG Reconfiguration complete for context[name=c387f44] at URI jar:file:/nix/store/5blcqfhk5f1lcg13kkfdhmn8l318w6bf-minion-3.0.12/share/minion/Minion-jfx.jar!/log4j2.xml (org.apache.logging.log4j.core.LoggerContext@1c8c0d01) with optional ClassLoader: null
2026-07-06 17:23:41,434 JavaFX Application Thread DEBUG Shutdown hook enabled. Registering a new one.
2026-07-06 17:23:41,435 JavaFX Application Thread DEBUG LoggerContext[name=c387f44, org.apache.logging.log4j.core.LoggerContext@1c8c0d01] started OK.
INFO  2026-07-06 17:23:41,446 [JavaFX Application Thread] gg.minion.Minion:logSystemInformation(138): os.name=Linux
INFO  2026-07-06 17:23:41,447 [JavaFX Application Thread] gg.minion.Minion:logSystemInformation(139): os.version=7.1.2-zen1
INFO  2026-07-06 17:23:41,447 [JavaFX Application Thread] gg.minion.Minion:logSystemInformation(140): os.arch=amd64
INFO  2026-07-06 17:23:41,447 [JavaFX Application Thread] gg.minion.Minion:logSystemInformation(141): java.runtime.version=21.0.10+7-nixos
INFO  2026-07-06 17:23:41,447 [JavaFX Application Thread] gg.minion.Minion:logSystemInformation(142): java.class.path=/nix/store/5blcqfhk5f1lcg13kkfdhmn8l318w6bf-minion-3.0.12/share/minion/Minion-jfx.jar
INFO  2026-07-06 17:23:41,448 [JavaFX Application Thread] gg.minion.Minion:logSystemInformation(143): java.library.path=/nix/store/07hbqpal7gzjw24649zdnwww1rw6y5qi-openjdk-8u502-b01-jre/lib/amd64/server:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
INFO  2026-07-06 17:23:41,448 [JavaFX Application Thread] gg.minion.Minion:logSystemInformation(144): user.language=ru
INFO  2026-07-06 17:23:41,448 [JavaFX Application Thread] gg.minion.Minion:logSystemInformation(145): user.home=/home/lucerno
INFO  2026-07-06 17:23:41,448 [JavaFX Application Thread] gg.minion.Minion:logSystemInformation(146): user.dir=/home/lucerno/nixos-config
INFO  2026-07-06 17:23:41,448 [JavaFX Application Thread] gg.minion.Minion:start(46): Attempting to start Minion...
DEBUG 2026-07-06 17:23:41,952 [JavaFX Application Thread] gg.minion.controller.MinionController:initWindowControls(523): Controls initialized.
DEBUG 2026-07-06 17:23:41,953 [JavaFX Application Thread] gg.minion.util.FeedClient:checkNetworkConnections(106): Starting network check ...
DEBUG 2026-07-06 17:23:41,954 [JavaFX Application Thread] gg.minion.util.FeedClient:getRoutePlanner(61): System Default Http Proxy.
DEBUG 2026-07-06 17:23:42,393 [Thread-7] gg.minion.util.FeedClient:run(159): Ping Status for http://cdn.mmoui.com/: 200
DEBUG 2026-07-06 17:23:42,393 [Thread-6] gg.minion.util.FeedClient:run(159): Ping Status for http://api.mmoui.com/: 200
DEBUG 2026-07-06 17:23:42,719 [JavaFX Application Thread] gg.minion.controller.MinionController:initBuildAndVersion(309): Version: 3.0.12
DEBUG 2026-07-06 17:23:42,719 [JavaFX Application Thread] gg.minion.controller.MinionController:initBuildAndVersion(310): Build: 9eb23ddab38eccb03dc7a1b3f4c6e645d7bae843
DEBUG 2026-07-06 17:23:42,719 [JavaFX Application Thread] gg.minion.controller.MinionController:initBuildAndVersion(311): Libs Build: 34
DEBUG 2026-07-06 17:23:42,719 [JavaFX Application Thread] gg.minion.controller.MinionController:initBuildAndVersion(312): Installer Build: 3.0.12
DEBUG 2026-07-06 17:23:43,017 [Data Initialization Thread] gg.minion.util.GameManager:addGameConfig(117): Adding new GameConfig: ''World of Warcraft''.
июл. 06, 2026 5:23:43 PM javafx.scene.CssStyleHelper calculateValue
WARNING: Caught 'java.lang.ClassCastException: class java.lang.String cannot be cast to class javafx.scene.paint.Color (java.lang.String is in module java.base of loader 'bootstrap'; javafx.scene.paint.Color is in module javafx.graphics@21.0.10 of loader 'platform')' while converting value for '-fx-highlight-fill' from rule '*.text-input' in stylesheet jrt:/javafx.controls/com/sun/javafx/scene/control/skin/modena/modena.bss
июл. 06, 2026 5:23:43 PM javafx.scene.CssStyleHelper calculateValue
WARNING: Could not resolve '-fx-text-inner-color' while resolving lookups for '-fx-highlight-text-fill' from rule '*.text-input' in stylesheet jrt:/javafx.controls/com/sun/javafx/scene/control/skin/modena/modena.bss
июл. 06, 2026 5:23:43 PM javafx.scene.CssStyleHelper calculateValue
WARNING: Caught 'java.lang.ClassCastException: class java.lang.String cannot be cast to class javafx.scene.paint.Color (java.lang.String is in module java.base of loader 'bootstrap'; javafx.scene.paint.Color is in module javafx.graphics@21.0.10 of loader 'platform')' while converting value for '-fx-prompt-text-fill' from rule '*.text-input' in stylesheet jrt:/javafx.controls/com/sun/javafx/scene/control/skin/modena/modena.bss
июл. 06, 2026 5:23:43 PM javafx.scene.CssStyleHelper calculateValue
WARNING: Caught 'java.lang.ClassCastException: class java.lang.String cannot be cast to class javafx.scene.paint.Paint (java.lang.String is in module java.base of loader 'bootstrap'; javafx.scene.paint.Paint is in module javafx.graphics@21.0.10 of loader 'platform')' while converting value for '-fx-background-color' from rule '*.scroll-pane>*.viewport' in stylesheet jrt:/javafx.controls/com/sun/javafx/scene/control/skin/modena/modena.bss
июл. 06, 2026 5:23:43 PM javafx.scene.CssStyleHelper calculateValue
WARNING: Caught 'java.lang.ClassCastException: class java.lang.String cannot be cast to class javafx.scene.paint.Color (java.lang.String is in module java.base of loader 'bootstrap'; javafx.scene.paint.Color is in module javafx.graphics@21.0.10 of loader 'platform')' while converting value for '-fx-background-color' from rule '*.text-area *.content' in stylesheet jrt:/javafx.controls/com/sun/javafx/scene/control/skin/modena/modena.bss
июл. 06, 2026 5:23:43 PM javafx.scene.CssStyleHelper calculateValue
WARNING: Caught 'java.lang.ClassCastException: class java.lang.String cannot be cast to class javafx.scene.paint.Color (java.lang.String is in module java.base of loader 'bootstrap'; javafx.scene.paint.Color is in module javafx.graphics@21.0.10 of loader 'platform')' while converting value for '-fx-effect' from rule '*.scroll-bar:vertical>*.increment-button>*.increment-arrow' in stylesheet jrt:/javafx.controls/com/sun/javafx/scene/control/skin/modena/modena.bss
июл. 06, 2026 5:23:43 PM javafx.scene.CssStyleHelper calculateValue
WARNING: Caught 'java.lang.ClassCastException: class java.lang.String cannot be cast to class javafx.scene.paint.Color (java.lang.String is in module java.base of loader 'bootstrap'; javafx.scene.paint.Color is in module javafx.graphics@21.0.10 of loader 'platform')' while converting value for '-fx-effect' from rule '*.scroll-bar:vertical>*.decrement-button>*.decrement-arrow' in stylesheet jrt:/javafx.controls/com/sun/javafx/scene/control/skin/modena/modena.bss
июл. 06, 2026 5:23:43 PM javafx.scene.CssStyleHelper calculateValue
WARNING: Caught 'java.lang.ClassCastException: class java.lang.String cannot be cast to class javafx.scene.paint.Color (java.lang.String is in module java.base of loader 'bootstrap'; javafx.scene.paint.Color is in module javafx.graphics@21.0.10 of loader 'platform')' while converting value for '-fx-effect' from rule '*.scroll-bar:horizontal>*.increment-button>*.increment-arrow' in stylesheet jrt:/javafx.controls/com/sun/javafx/scene/control/skin/modena/modena.bss
июл. 06, 2026 5:23:43 PM javafx.scene.CssStyleHelper calculateValue
WARNING: Caught 'java.lang.ClassCastException: class java.lang.String cannot be cast to class javafx.scene.paint.Color (java.lang.String is in module java.base of loader 'bootstrap'; javafx.scene.paint.Color is in module javafx.graphics@21.0.10 of loader 'platform')' while converting value for '-fx-effect' from rule '*.scroll-bar:horizontal>*.decrement-button>*.decrement-arrow' in stylesheet jrt:/javafx.controls/com/sun/javafx/scene/control/skin/modena/modena.bss
июл. 06, 2026 5:23:43 PM javafx.scene.CssStyleHelper calculateValue
WARNING: Caught 'java.lang.ClassCastException: class java.lang.String cannot be cast to class javafx.scene.paint.Color (java.lang.String is in module java.base of loader 'bootstrap'; javafx.scene.paint.Color is in module javafx.graphics@21.0.10 of loader 'platform')' while converting value for '-fx-background-color' from rule '*.scroll-pane>*.corner' in stylesheet jrt:/javafx.controls/com/sun/javafx/scene/control/skin/modena/modena.bss
DEBUG 2026-07-06 17:23:43,307 [Data Initialization Thread] gg.minion.util.GameManager:addGameConfig(117): Adding new GameConfig: ''Elder Scrolls Online''.
DEBUG 2026-07-06 17:23:43,931 [Data Initialization Thread] gg.minion.util.ProgressManager:lambda$null$1(37): Adding GamInstall ''ESO-2'' to ProgressManager.
DEBUG 2026-07-06 17:23:44,018 [Data Initialization Thread] gg.minion.controller.MinionController:detectGames(711): Skipping scan for ''WOW''.
DEBUG 2026-07-06 17:23:44,019 [Data Initialization Thread] gg.minion.controller.MinionController:detectGames(711): Skipping scan for ''ESO''.
ERROR 2026-07-06 17:23:44,022 [Thread-26] gg.minion.Minion:uncaughtException(104): Uncaught exception: java.util.ConcurrentModificationException
	at java.base/java.util.HashMap$HashIterator.nextNode(HashMap.java:1605)
	at java.base/java.util.HashMap$KeyIterator.next(HashMap.java:1628)
	at javafx.base/com.sun.javafx.collections.ObservableSetWrapper$1.next(ObservableSetWrapper.java:219)
	at java.base/java.util.Iterator.forEachRemaining(Iterator.java:133)
	at java.base/java.util.Spliterators$IteratorSpliterator.forEachRemaining(Spliterators.java:1939)
	at java.base/java.util.stream.AbstractPipeline.copyInto(AbstractPipeline.java:509)
	at java.base/java.util.stream.AbstractPipeline.wrapAndCopyInto(AbstractPipeline.java:499)
	at java.base/java.util.stream.ReduceOps$ReduceOp.evaluateSequential(ReduceOps.java:921)
	at java.base/java.util.stream.AbstractPipeline.evaluate(AbstractPipeline.java:234)
	at java.base/java.util.stream.ReferencePipeline.collect(ReferencePipeline.java:682)
	at gg.minion.controller.InstalledPane.lambda$search$21(InstalledPane.java:332)
	at java.base/java.lang.Thread.run(Thread.java:1583)

ERROR 2026-07-06 17:23:44,022 [Thread-25] gg.minion.Minion:uncaughtException(104): Uncaught exception: java.util.ConcurrentModificationException
	at java.base/java.util.HashMap$HashIterator.nextNode(HashMap.java:1605)
	at java.base/java.util.HashMap$KeyIterator.next(HashMap.java:1628)
	at javafx.base/com.sun.javafx.collections.ObservableSetWrapper$1.next(ObservableSetWrapper.java:219)
	at java.base/java.util.Iterator.forEachRemaining(Iterator.java:133)
	at java.base/java.util.Spliterators$IteratorSpliterator.forEachRemaining(Spliterators.java:1939)
	at java.base/java.util.stream.AbstractPipeline.copyInto(AbstractPipeline.java:509)
	at java.base/java.util.stream.AbstractPipeline.wrapAndCopyInto(AbstractPipeline.java:499)
	at java.base/java.util.stream.ReduceOps$ReduceOp.evaluateSequential(ReduceOps.java:921)
	at java.base/java.util.stream.AbstractPipeline.evaluate(AbstractPipeline.java:234)
	at java.base/java.util.stream.ReferencePipeline.collect(ReferencePipeline.java:682)
	at gg.minion.controller.InstalledPane.lambda$search$21(InstalledPane.java:332)
	at java.base/java.lang.Thread.run(Thread.java:1583)

ERROR 2026-07-06 17:23:44,023 [Thread-39] gg.minion.Minion:uncaughtException(104): Uncaught exception: java.util.ConcurrentModificationException
	at java.base/java.util.HashMap$HashIterator.nextNode(HashMap.java:1605)
	at java.base/java.util.HashMap$KeyIterator.next(HashMap.java:1628)
	at javafx.base/com.sun.javafx.collections.ObservableSetWrapper$1.next(ObservableSetWrapper.java:219)
	at java.base/java.util.Iterator.forEachRemaining(Iterator.java:133)
	at java.base/java.util.Spliterators$IteratorSpliterator.forEachRemaining(Spliterators.java:1939)
	at java.base/java.util.stream.AbstractPipeline.copyInto(AbstractPipeline.java:509)
	at java.base/java.util.stream.AbstractPipeline.wrapAndCopyInto(AbstractPipeline.java:499)
	at java.base/java.util.stream.ReduceOps$ReduceOp.evaluateSequential(ReduceOps.java:921)
	at java.base/java.util.stream.AbstractPipeline.evaluate(AbstractPipeline.java:234)
	at java.base/java.util.stream.ReferencePipeline.collect(ReferencePipeline.java:682)
	at gg.minion.controller.InstalledPane.lambda$search$21(InstalledPane.java:332)
	at java.base/java.lang.Thread.run(Thread.java:1583)

DEBUG 2026-07-06 17:23:44,466 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibCharacterKnowledge/LibCharacterKnowledge.txt
DEBUG 2026-07-06 17:23:44,467 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibCharacterKnowledge/LibCharacterKnowledge.txt
DEBUG 2026-07-06 17:23:44,467 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/CustomCompassPins/CustomCompassPins.txt
DEBUG 2026-07-06 17:23:44,469 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/CustomCompassPins/CustomCompassPins.txt
DEBUG 2026-07-06 17:23:44,469 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibGroupCombatStats/LibGroupCombatStats.txt
DEBUG 2026-07-06 17:23:44,470 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibGroupCombatStats/LibGroupCombatStats.txt
DEBUG 2026-07-06 17:23:44,470 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibAsync/LibAsync.txt
DEBUG 2026-07-06 17:23:44,470 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibAsync/LibAsync.txt
DEBUG 2026-07-06 17:23:44,471 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/HodorReflexes/HodorReflexes.txt
DEBUG 2026-07-06 17:23:44,471 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/HodorReflexes/HodorReflexes.txt
DEBUG 2026-07-06 17:23:44,472 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibUnits2/LibUnits2.txt
DEBUG 2026-07-06 17:23:44,472 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibUnits2/LibUnits2.txt
DEBUG 2026-07-06 17:23:44,472 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibSlashCommander/LibSlashCommander.txt
DEBUG 2026-07-06 17:23:44,473 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibSlashCommander/LibSlashCommander.txt
DEBUG 2026-07-06 17:23:44,474 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/AmIBlockingPlus/AmIBlockingPlus.txt
DEBUG 2026-07-06 17:23:44,474 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/AmIBlockingPlus/AmIBlockingPlus.txt
DEBUG 2026-07-06 17:23:44,475 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/SkyShards/SkyShards.txt
DEBUG 2026-07-06 17:23:44,475 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/SkyShards/SkyShards.txt
DEBUG 2026-07-06 17:23:44,475 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/MiniMap/MiniMap.txt
DEBUG 2026-07-06 17:23:44,475 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/MiniMap/MiniMap.txt
DEBUG 2026-07-06 17:23:44,475 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibGroupBroadcast/LibGroupBroadcast.txt
DEBUG 2026-07-06 17:23:44,475 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibGroupBroadcast/LibGroupBroadcast.txt
DEBUG 2026-07-06 17:23:44,475 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibNotification/LibNotification.txt
DEBUG 2026-07-06 17:23:44,476 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibNotification/LibNotification.txt
DEBUG 2026-07-06 17:23:44,476 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibMapData/LibMapData.txt
DEBUG 2026-07-06 17:23:44,476 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibMapData/LibMapData.txt
DEBUG 2026-07-06 17:23:44,476 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/Awareness/Awareness.txt
DEBUG 2026-07-06 17:23:44,476 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(354): Awareness - TOC Version: 2.1.1
DEBUG 2026-07-06 17:23:44,478 [Thread-42] gg.minion.service.AddOnDetectionService:detectAddOn(268): No addons match Awareness
DEBUG 2026-07-06 17:23:44,478 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibMapPing/LibMapPing.txt
DEBUG 2026-07-06 17:23:44,479 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibMapPing/LibMapPing.txt
DEBUG 2026-07-06 17:23:44,479 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/VigorCounter/VigorCounter.txt
DEBUG 2026-07-06 17:23:44,479 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(354): VigorCounter - TOC Version: 1
DEBUG 2026-07-06 17:23:44,480 [Thread-42] gg.minion.service.AddOnDetectionService:detectAddOn(268): No addons match VigorCounter
DEBUG 2026-07-06 17:23:44,480 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/Sblijenie/Sblijenie.txt
DEBUG 2026-07-06 17:23:44,480 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(354): Sblijenie - TOC Version: 1.1
DEBUG 2026-07-06 17:23:44,481 [Thread-42] gg.minion.service.AddOnDetectionService:detectAddOn(268): No addons match Sblijenie
DEBUG 2026-07-06 17:23:44,482 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LootLog/LootLog.txt
DEBUG 2026-07-06 17:23:44,482 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LootLog/LootLog.txt
DEBUG 2026-07-06 17:23:44,482 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibSets/LibSets.txt
DEBUG 2026-07-06 17:23:44,482 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibSets/LibSets.txt
DEBUG 2026-07-06 17:23:44,482 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibMapPins-1.0/LibMapPins-1.0.txt
DEBUG 2026-07-06 17:23:44,482 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibMapPins-1.0/LibMapPins-1.0.txt
DEBUG 2026-07-06 17:23:44,482 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/RuESO/RuESO.txt
DEBUG 2026-07-06 17:23:44,482 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/RuESO/RuESO.txt
DEBUG 2026-07-06 17:23:44,483 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/CombatMetrics/CombatMetrics.txt
DEBUG 2026-07-06 17:23:44,483 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/CombatMetrics/CombatMetrics.txt
DEBUG 2026-07-06 17:23:44,483 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/ConvergenceAlert/ConvergenceAlert.txt
DEBUG 2026-07-06 17:23:44,483 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(354): ConvergenceAlert - TOC Version: 1.0
DEBUG 2026-07-06 17:23:44,484 [Thread-42] gg.minion.service.AddOnDetectionService:detectAddOn(268): No addons match ConvergenceAlert
DEBUG 2026-07-06 17:23:44,484 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibTreasure/LibTreasure.txt
DEBUG 2026-07-06 17:23:44,484 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibTreasure/LibTreasure.txt
DEBUG 2026-07-06 17:23:44,484 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibGPS/LibGPS.txt
DEBUG 2026-07-06 17:23:44,484 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibGPS/LibGPS.txt
DEBUG 2026-07-06 17:23:44,485 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibAddonMenu-2.0/LibAddonMenu-2.0.txt
DEBUG 2026-07-06 17:23:44,485 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibAddonMenu-2.0/LibAddonMenu-2.0.txt
DEBUG 2026-07-06 17:23:44,485 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/PersonalAssistant/PersonalAssistant.txt
DEBUG 2026-07-06 17:23:44,485 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/PersonalAssistant/PersonalAssistant.txt
DEBUG 2026-07-06 17:23:44,485 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibMediaProvider/LibMediaProvider.txt
DEBUG 2026-07-06 17:23:44,485 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LibMediaProvider/LibMediaProvider.txt
DEBUG 2026-07-06 17:23:44,485 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LostTreasure/LostTreasure.txt
DEBUG 2026-07-06 17:23:44,485 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LostTreasure/LostTreasure.txt
DEBUG 2026-07-06 17:23:44,485 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(333): interrogating TOC: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LoreBooks/LoreBooks.txt
DEBUG 2026-07-06 17:23:44,485 [Thread-42] gg.minion.service.AddOnDetectionService:interrogateDirs(380): Toc not found for: /home/lucerno/Документы/Elder Scrolls Online/live/AddOns/LoreBooks/LoreBooks.txt
DEBUG 2026-07-06 17:23:44,509 [JavaFX Application Thread] gg.minion.controller.MinionController:lambda$initWindowControls$14(518): GameInstall changed to ESO-2.
INFO  2026-07-06 17:23:44,511 [Download Service Thread] gg.minion.util.DownloadManager:lambda$startUpdater$0(84): Starting UpdateManager.
DEBUG 2026-07-06 17:23:44,512 [JavaFX Application Thread] gg.minion.controller.MinionController:startFeedUpdateTimer(810): Starting feed refresh thread with 60 minute interval.
DEBUG 2026-07-06 17:23:44,512 [Download Service Thread] gg.minion.util.DownloadManager:lambda$startUpdater$0(89): PreTake - DownloadQueue size: 0
DEBUG 2026-07-06 17:23:47,890 [JavaFX Application Thread] gg.minion.Minion:stop(109): Close called.
2026-07-06 17:23:47,892 pool-2-thread-1 DEBUG Stopping LoggerContext[name=c387f44, org.apache.logging.log4j.core.LoggerContext@1c8c0d01]
2026-07-06 17:23:47,893 pool-2-thread-1 DEBUG Stopping LoggerContext[name=c387f44, org.apache.logging.log4j.core.LoggerContext@1c8c0d01]...
DEBUG 2026-07-06 17:23:47,893 [Thread-3] gg.minion.MinionShutdownHook:run(21): Shutdown hook called.
2026-07-06 17:23:47,894 pool-2-thread-1 DEBUG Shutting down FileManager /home/lucerno/.minion/minion.log
2026-07-06 17:23:47,894 pool-2-thread-1 DEBUG OutputStream closed
2026-07-06 17:23:47,895 pool-2-thread-1 DEBUG Shut down FileManager /home/lucerno/.minion/minion.log, all resources released: true
2026-07-06 17:23:47,895 pool-2-thread-1 DEBUG Appender MinionLog stopped with status true
2026-07-06 17:23:47,895 pool-2-thread-1 DEBUG Shutting down OutputStreamManager SYSTEM_OUT.false.false
2026-07-06 17:23:47,895 pool-2-thread-1 DEBUG OutputStream closed
2026-07-06 17:23:47,895 pool-2-thread-1 DEBUG Shut down OutputStreamManager SYSTEM_OUT.false.false, all resources released: true
2026-07-06 17:23:47,895 pool-2-thread-1 DEBUG Appender STDOUT stopped with status true
2026-07-06 17:23:47,895 pool-2-thread-1 DEBUG Shutting down OutputStreamManager SYSTEM_OUT.false.false-2
2026-07-06 17:23:47,895 pool-2-thread-1 DEBUG OutputStream closed
2026-07-06 17:23:47,895 pool-2-thread-1 DEBUG Shut down OutputStreamManager SYSTEM_OUT.false.false-2, all resources released: true
2026-07-06 17:23:47,895 pool-2-thread-1 DEBUG Appender DefaultConsole-2 stopped with status true
2026-07-06 17:23:47,895 pool-2-thread-1 DEBUG Stopped XmlConfiguration[location=jar:file:/nix/store/5blcqfhk5f1lcg13kkfdhmn8l318w6bf-minion-3.0.12/share/minion/Minion-jfx.jar!/log4j2.xml] OK
2026-07-06 17:23:47,895 pool-2-thread-1 DEBUG Stopped LoggerContext[name=c387f44, org.apache.logging.log4j.core.LoggerContext@1c8c0d01] with status true
    ~/nixos-config    main 

### Screenshots

https://github.com/user-attachments/assets/dbb0022a-55c4-4d11-b394-86f4b60b07db
https://github.com/user-attachments/assets/4355e12d-7786-48ad-9658-810d7eaae62b

### Relevant log output
```console
    ~/nixos-config    main  minion                                              ✔  17:12:22  
WARNING: Unknown module: javafx.graphics specified to --add-exports
WARNING: Unknown module: javafx.graphics specified to --add-exports
WARNING: Unknown module: javafx.graphics specified to --add-opens
Error: Could not find or load main class gg.minion.Minion
Caused by: java.lang.NoClassDefFoundError: javafx/application/Application
```
### Additional context

_No response_

### System metadata

    ~  nix-shell -p nix-info --run "nix-info -m"                                                                                                                                              ✔  17:28:12  
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.2-zen1, NixOS, 26.05 (Yarara), 26.05.20260704.a50de1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/dglci4hwjqyasa8lkl7ppljmv5aw1viz-source`

    ~                                                                                                                                                                                 ✔  24s   17:28:51  

### Notify maintainers

Maintainers
Patrick (@PatrickDaG) <patrick-nixos@failmail.dev>
@PatrickDaG — Could you please take a look at this? Minion fails to start with JavaFX missing in OpenJDK 21. I've included a temporary workaround using an older commit, but the package needs a proper fix (adding openjfx dependency and passing --module-path).

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538978
