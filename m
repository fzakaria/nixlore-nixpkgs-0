From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: 0.14.3 -> 0.14.5
Date: Sat, 20 Jun 2026 14:38:03 +0000
Message-ID: <533577.c4758534770@nixpkgs.nixlore.dev>
In-Reply-To: <533577@nixpkgs.nixlore.dev>
References: <533577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533577#issuecomment-4758534770
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please fix the Darwin builds ?

No, because I don't understand why they fail, even after looking at the logs.
```
signal-cli> #2: ObjectId: 2.5.29.19 Criticality=true 
signal-cli> BasicConstraints:[ 
signal-cli>   CA:true 
signal-cli>   PathLen: no limit 
signal-cli> ] 
signal-cli>  
signal-cli> #3: ObjectId: 2.5.29.14 Criticality=false 
signal-cli> SubjectKeyIdentifier [ 
signal-cli> KeyIdentifier [ 
signal-cli> 0000: 80 6D 76 0C AB 48 DA C5   82 7A E8 2F C7 70 06 5B  .mv..H...z./.p.[ 
signal-cli> 0010: 1F 82 90 D3                                        .... 
signal-cli> ] 
signal-cli> ] 
signal-cli>  
signal-cli> Trust this certificate? [no]:  Certificate was added to keystore 
signal-cli> no configure script, doing nothing 
signal-cli> Running phase: buildPhase 
signal-cli>  
signal-cli> Welcome to Gradle 9.4.1! 
signal-cli>  
signal-cli> Here are the highlights of this release: 
signal-cli>  - Java 26 support 
signal-cli>  - Non-class-based JVM tests 
signal-cli>  - Enhanced console progress bar 
signal-cli>  
signal-cli> For more details see https://docs.gradle.org/9.4.1/release-notes.html 
signal-cli>  
signal-cli> To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/9.4.1/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation. 
signal-cli>  
signal-cli> FAILURE: Build failed with an exception. 
signal-cli>  
signal-cli> * What went wrong: 
signal-cli> Could not connect to the Gradle daemon. 
signal-cli> Daemon uid: a5dba8cb-96aa-4277-8320-31fa4ba55615 with diagnostics: 
signal-cli> Daemon pid: 53662 
signal-cli>   log file: /nix/build/nix-18353-565449860/tmp.2q6i1QjaqH/daemon/9.4.1/daemon-53662.out.log 
signal-cli> ----- Last 20 lines from daemon log file - daemon-53662.out.log ----- 
signal-cli> 2026-06-20T11:29:33.032+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Ignoring remote address on loopback interface /fe80:0:0:0:0:0:0:1%lo0 
signal-cli> 2026-06-20T11:29:33.034+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /0:0:0:0:0:0:0:1%lo0 
signal-cli> 2026-06-20T11:29:33.036+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /127.0.0.1 
signal-cli> 2026-06-20T11:29:33.387+0000 [INFO] [org.gradle.launcher.daemon.server.Daemon] start() called on daemon - DefaultDaemonContext[uid=a5dba8cb-96aa-4277-8320-31fa4ba55615,javaHome=/nix/store/z9w1privp4k1qiqyq376q9hxsynwd34l-zulu-ca-jdk-25.0.3/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, 
c.,daemonRegistryDir=/nix/build/nix-18353-565449860/tmp.2q6i1QjaqH/daemon,pid=53662,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-18353-565449860/tmp.tkeqGkkNFB/keystore,-Djavax.net.ssl.tr 
tStorePassword=4AODHD6MBAVOIXUS,-Duser.country=US,-Duser.language=en,-Duser.variant] 
signal-cli> 2026-06-20T11:29:33.405+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [6338ecf4-869b-4bca-812b-4ef17ffcb8e4 port:49398, addresses:[localhost/127.0.0.1]]. 
signal-cli> 2026-06-20T11:29:33.460+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Sat Jun 20 11:29:33 UTC 2026, with address: [6338ecf4-869b-4bca-812b-4ef17ffcb8e4 port:49398, addresses:[localhost/127.0.0.1]] 
signal-cli> 2026-06-20T11:29:33.462+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [6338ecf4-869b-4bca-812b-4ef17ffcb8e4 port:49398, addresses:[localhost/127.0.0.1]] 
signal-cli> 2026-06-20T11:29:33.462+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=a5dba8cb-96aa-4277-8320-31fa4ba55615,javaHome=/nix/store/z9w1privp4k1qiqyq376q9hxsynwd34l-zulu-ca-jdk-25.0.3/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, 
c.,daemonRegistryDir=/nix/build/nix-18353-565449860/tmp.2q6i1QjaqH/daemon,pid=53662,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-18353-565449860/tmp.tkeqGkkNFB/keystore,-Djavax.net.ssl.tr 
tStorePassword=4AODHD6MBAVOIXUS,-Duser.country=US,-Duser.language=en,-Duser.variant] 
signal-cli> 2026-06-20T11:29:33.465+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [6338ecf4-869b-4bca-812b-4ef17ffcb8e4 port:49398, addresses:[localhost/127.0.0.1]], context: 
faultDaemonContext[uid=a5dba8cb-96aa-4277-8320-31fa4ba55615,javaHome=/nix/store/z9w1privp4k1qiqyq376q9hxsynwd34l-zulu-ca-jdk-25.0.3/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, 
c.,daemonRegistryDir=/nix/build/nix-18353-565449860/tmp.2q6i1QjaqH/daemon,pid=53662,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-18353-565449860/tmp.tkeqGkkNFB/keystore,-Djavax.net.ssl.tr 
tStorePassword=4AODHD6MBAVOIXUS,-Duser.country=US,-Duser.language=en,-Duser.variant] 
signal-cli> 2026-06-20T11:29:33.490+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry. 
signal-cli> 2026-06-20T11:29:33.503+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry. 
signal-cli> 2026-06-20T11:29:33.511+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry. 
signal-cli> 2026-06-20T11:29:33.520+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry. 
signal-cli> 2026-06-20T11:29:33.524+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry. 
signal-cli> 2026-06-20T11:29:33.535+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry. 
signal-cli> 2026-06-20T11:29:33.540+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started. 
signal-cli> 2026-06-20T11:29:33.542+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams... 
signal-cli> 2026-06-20T11:29:33.578+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon 
signal-cli> 2026-06-20T11:29:33.588+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon 
signal-cli> 2026-06-20T11:29:33.592+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log ----- 
signal-cli>  
signal-cli>  
signal-cli> * Try: 
signal-cli> > Run with --stacktrace option to get the stack trace. 
signal-cli> > Run with --info or --debug option to get more log output. 
signal-cli> > Run with --scan to get full insights from a Build Scan (powered by Develocity). 
signal-cli> > Get more help at https://help.gradle.org. 
error: Cannot build '/nix/store/s9d5iw9rl1agyzaw81iamyyrsaw35svl-signal-cli-0.14.5.drv'.
```
