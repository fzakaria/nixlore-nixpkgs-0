From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: unbreak darwin build
Date: Mon, 20 Apr 2026 08:09:55 +0000
Message-ID: <511412.c4278908449@nixpkgs.nixlore.dev>
In-Reply-To: <511412@nixpkgs.nixlore.dev>
References: <511412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511412#issuecomment-4278908449
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE: This is the log it's returning:
```
modrinth-app-unwrapped>    Compiling notify-debouncer-mini v0.7.0
modrinth-app-unwrapped>    Compiling zip v6.0.0
modrinth-app-unwrapped> error: theseus@0.12.6: Gradle build failed with exit status: 1
modrinth-app-unwrapped> error: failed to run custom build command for `theseus v0.12.6 (/nix/build/nix-5318-4230477504/source/packages/app-lib)`
modrinth-app-unwrapped> 
modrinth-app-unwrapped> Caused by:
modrinth-app-unwrapped>   process didn't exit successfully: `/nix/build/nix-5318-4230477504/source/target/release/build/theseus-7557bf20b16177bc/build-script-build` (exit status: 1)
modrinth-app-unwrapped>   --- stdout
modrinth-app-unwrapped>   cargo::rerun-if-changed=.env
modrinth-app-unwrapped>   cargo::rerun-if-changed=java/gradle
modrinth-app-unwrapped>   cargo::rerun-if-changed=java/src
modrinth-app-unwrapped>   cargo::rerun-if-changed=java/build.gradle.kts
modrinth-app-unwrapped>   cargo::rerun-if-changed=java/settings.gradle.kts
modrinth-app-unwrapped>   cargo::rerun-if-changed=java/gradle.properties
modrinth-app-unwrapped>   cargo::rustc-env=MODRINTH_URL=https://modrinth.com/
modrinth-app-unwrapped>   cargo::rustc-env=MODRINTH_API_BASE_URL=https://api.modrinth.com/
modrinth-app-unwrapped>   cargo::rustc-env=MODRINTH_API_URL=https://api.modrinth.com/v2/
modrinth-app-unwrapped>   cargo::rustc-env=MODRINTH_API_URL_V3=https://api.modrinth.com/v3/
modrinth-app-unwrapped>   cargo::rustc-env=MODRINTH_SOCKET_URL=wss://api.modrinth.com/
modrinth-app-unwrapped>   cargo::rustc-env=MODRINTH_LAUNCHER_META_URL=https://launcher-meta.modrinth.com/
modrinth-app-unwrapped>   cargo::rustc-env=JAVA_JARS_DIR=/nix/build/nix-5318-4230477504/source/target/x86_64-apple-darwin/release/build/theseus-2779a5a431fb42da/out/java/libs
modrinth-app-unwrapped> 
modrinth-app-unwrapped>   Welcome to Gradle 9.4.1!
modrinth-app-unwrapped> 
modrinth-app-unwrapped>   Here are the highlights of this release:
modrinth-app-unwrapped>    - Java 26 support
modrinth-app-unwrapped>    - Non-class-based JVM tests
modrinth-app-unwrapped>    - Enhanced console progress bar
modrinth-app-unwrapped> 
modrinth-app-unwrapped>   For more details see https://docs.gradle.org/9.4.1/release-notes.html
modrinth-app-unwrapped> 
modrinth-app-unwrapped>   To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/9.4.1/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
modrinth-app-unwrapped>   cargo::error=Gradle build failed with exit status: 1
modrinth-app-unwrapped> 
modrinth-app-unwrapped>   --- stderr
modrinth-app-unwrapped> 
modrinth-app-unwrapped>   FAILURE: Build failed with an exception.
modrinth-app-unwrapped> 
modrinth-app-unwrapped>   * What went wrong:
modrinth-app-unwrapped>   Could not connect to the Gradle daemon.
modrinth-app-unwrapped>   Daemon uid: 214b5888-9439-4a7e-97e6-55925e5e919d with diagnostics:
modrinth-app-unwrapped>   Daemon pid: 43302
modrinth-app-unwrapped>     log file: /nix/build/nix-5318-4230477504/tmp.I4xjAtTrOO/daemon/9.4.1/daemon-43302.out.log
modrinth-app-unwrapped>   ----- Last 20 lines from daemon log file - daemon-43302.out.log -----
modrinth-app-unwrapped>   2026-04-19T16:10:04.740+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Ignoring remote address on loopback interface /fe80:0:0:0:0:0:0:1%lo0
modrinth-app-unwrapped>   2026-04-19T16:10:04.740+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /0:0:0:0:0:0:0:1%lo0
modrinth-app-unwrapped>   2026-04-19T16:10:04.740+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /127.0.0.1
modrinth-app-unwrapped>   2026-04-19T16:10:04.859+0000 [INFO] [org.gradle.launcher.daemon.server.Daemon] start() called on daemon - DefaultDaemonContext[uid=214b5888-9439-4a7e-97e6-55925e5e919d,javaHome=/nix/store/nim3kymi6cjyqi681qwh1ph5vzdrnh5w-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5318-4230477504/tmp.I4xjAtTrOO/daemon,pid=43302,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5318-4230477504/tmp.sfDxDkGPlI/keystore,-Djavax.net.ssl.trustStorePassword=UCYXQTI2YME2YHB3,-Duser.country=US,-Duser.language=en,-Duser.variant]
modrinth-app-unwrapped>   2026-04-19T16:10:04.873+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [88e5e53b-e3b2-4481-bab2-8c3d4fc81f5d port:49281, addresses:[localhost/127.0.0.1]].
modrinth-app-unwrapped>   2026-04-19T16:10:04.894+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Sun Apr 19 16:10:04 UTC 2026, with address: [88e5e53b-e3b2-4481-bab2-8c3d4fc81f5d port:49281, addresses:[localhost/127.0.0.1]]
modrinth-app-unwrapped>   2026-04-19T16:10:04.894+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [88e5e53b-e3b2-4481-bab2-8c3d4fc81f5d port:49281, addresses:[localhost/127.0.0.1]]
modrinth-app-unwrapped>   2026-04-19T16:10:04.895+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=214b5888-9439-4a7e-97e6-55925e5e919d,javaHome=/nix/store/nim3kymi6cjyqi681qwh1ph5vzdrnh5w-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5318-4230477504/tmp.I4xjAtTrOO/daemon,pid=43302,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5318-4230477504/tmp.sfDxDkGPlI/keystore,-Djavax.net.ssl.trustStorePassword=UCYXQTI2YME2YHB3,-Duser.country=US,-Duser.language=en,-Duser.variant]
modrinth-app-unwrapped>   2026-04-19T16:10:04.897+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [88e5e53b-e3b2-4481-bab2-8c3d4fc81f5d port:49281, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=214b5888-9439-4a7e-97e6-55925e5e919d,javaHome=/nix/store/nim3kymi6cjyqi681qwh1ph5vzdrnh5w-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5318-4230477504/tmp.I4xjAtTrOO/daemon,pid=43302,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5318-4230477504/tmp.sfDxDkGPlI/keystore,-Djavax.net.ssl.trustStorePassword=UCYXQTI2YME2YHB3,-Duser.country=US,-Duser.language=en,-Duser.variant]
modrinth-app-unwrapped>   2026-04-19T16:10:04.908+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
modrinth-app-unwrapped>   2026-04-19T16:10:04.917+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
modrinth-app-unwrapped>   2026-04-19T16:10:04.922+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
modrinth-app-unwrapped>   2026-04-19T16:10:04.932+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
modrinth-app-unwrapped>   2026-04-19T16:10:04.933+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
modrinth-app-unwrapped>   2026-04-19T16:10:04.941+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
modrinth-app-unwrapped>   2026-04-19T16:10:04.945+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
modrinth-app-unwrapped>   2026-04-19T16:10:04.947+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
modrinth-app-unwrapped>   2026-04-19T16:10:04.985+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
modrinth-app-unwrapped>   2026-04-19T16:10:05.002+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
modrinth-app-unwrapped>   2026-04-19T16:10:05.003+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----
modrinth-app-unwrapped> 
modrinth-app-unwrapped> 
modrinth-app-unwrapped>   * Try:
modrinth-app-unwrapped>   > Run with --stacktrace option to get the stack trace.
modrinth-app-unwrapped>   > Run with --info or --debug option to get more log output.
modrinth-app-unwrapped>   > Run with --scan to get full insights from a Build Scan (powered by Develocity).
modrinth-app-unwrapped>   > Get more help at https://help.gradle.org./
modrinth-app-unwrapped> warning: build failed, waiting for other jobs to finish...
modrinth-app-unwrapped>        Error failed to build app: failed to build app
```
