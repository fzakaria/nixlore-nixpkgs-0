From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: unbreak darwin build
Date: Thu, 30 Apr 2026 13:38:04 +0000
Message-ID: <511412.r4205582030@nixpkgs.nixlore.dev>
In-Reply-To: <511412@nixpkgs.nixlore.dev>
References: <511412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511412#pullrequestreview-4205582030
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually with `sandbox = "relaxed"` I actually ran into this issue: 
```
modrinth-app-unwrapped>   * What went wrong:
modrinth-app-unwrapped>   Could not connect to the Gradle daemon.
modrinth-app-unwrapped>   Daemon uid: 8525a415-e0e4-49b0-bc4e-20b721b20603 with diagnostics:
modrinth-app-unwrapped>   Daemon pid: 8986
modrinth-app-unwrapped>     log file: /nix/var/nix/builds/nix-98513-709046211/tmp.qZ6PPFexzb/daemon/9.4.1/daemon-8986.out.log
modrinth-app-unwrapped>   ----- Last 20 lines from daemon log file - daemon-8986.out.log -----
modrinth-app-unwrapped>   2026-04-30T13:37:12.469+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Ignoring remote address on loopback interface /fe80:0:0:0:0:0:0:1%lo0
modrinth-app-unwrapped>   2026-04-30T13:37:12.469+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /0:0:0:0:0:0:0:1%lo0
modrinth-app-unwrapped>   2026-04-30T13:37:12.469+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /127.0.0.1
modrinth-app-unwrapped>   2026-04-30T13:37:12.781+0000 [INFO] [org.gradle.launcher.daemon.server.Daemon] start() called on daemon - DefaultDaemonContext[uid=8525a415-e0e4-49b0-bc4e-20b721b20603,javaHome=/nix/store/f3m44k6jy7if29fgpkskislcw0zawi1d-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-98513-709046211/tmp.qZ6PPFexzb/daemon,pid=8986,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-98513-709046211/tmp.o3hSgRGS5U/keystore,-Djavax.net.ssl.trustStorePassword=GEJVSU7TFDVSQOY7,-Duser.country=AU,-Duser.language=en,-Duser.variant]
modrinth-app-unwrapped>   2026-04-30T13:37:12.801+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [061632de-43be-48b7-90b1-a9ecf4009c82 port:61553, addresses:[localhost/127.0.0.1]].
modrinth-app-unwrapped>   2026-04-30T13:37:12.815+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Thu Apr 30 13:37:12 UTC 2026, with address: [061632de-43be-48b7-90b1-a9ecf4009c82 port:61553, addresses:[localhost/127.0.0.1]]
modrinth-app-unwrapped>   2026-04-30T13:37:12.815+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [061632de-43be-48b7-90b1-a9ecf4009c82 port:61553, addresses:[localhost/127.0.0.1]]
modrinth-app-unwrapped>   2026-04-30T13:37:12.816+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=8525a415-e0e4-49b0-bc4e-20b721b20603,javaHome=/nix/store/f3m44k6jy7if29fgpkskislcw0zawi1d-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-98513-709046211/tmp.qZ6PPFexzb/daemon,pid=8986,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-98513-709046211/tmp.o3hSgRGS5U/keystore,-Djavax.net.ssl.trustStorePassword=GEJVSU7TFDVSQOY7,-Duser.country=AU,-Duser.language=en,-Duser.variant]
modrinth-app-unwrapped>   2026-04-30T13:37:12.817+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [061632de-43be-48b7-90b1-a9ecf4009c82 port:61553, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=8525a415-e0e4-49b0-bc4e-20b721b20603,javaHome=/nix/store/f3m44k6jy7if29fgpkskislcw0zawi1d-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-98513-709046211/tmp.qZ6PPFexzb/daemon,pid=8986,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-98513-709046211/tmp.o3hSgRGS5U/keystore,-Djavax.net.ssl.trustStorePassword=GEJVSU7TFDVSQOY7,-Duser.country=AU,-Duser.language=en,-Duser.variant]
modrinth-app-unwrapped>   2026-04-30T13:37:12.824+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
modrinth-app-unwrapped>   2026-04-30T13:37:12.835+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
modrinth-app-unwrapped>   2026-04-30T13:37:12.842+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
modrinth-app-unwrapped>   2026-04-30T13:37:12.844+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
modrinth-app-unwrapped>   2026-04-30T13:37:12.845+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
modrinth-app-unwrapped>   2026-04-30T13:37:12.867+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
modrinth-app-unwrapped>   2026-04-30T13:37:12.876+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
modrinth-app-unwrapped>   2026-04-30T13:37:12.879+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
modrinth-app-unwrapped>   2026-04-30T13:37:12.907+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
modrinth-app-unwrapped>   2026-04-30T13:37:12.915+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
modrinth-app-unwrapped>   2026-04-30T13:37:12.916+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----
modrinth-app-unwrapped>
modrinth-app-unwrapped>
modrinth-app-unwrapped>   * Try:
modrinth-app-unwrapped>   > Run with --stacktrace option to get the stack trace.
modrinth-app-unwrapped>   > Run with --info or --debug option to get more log output.
modrinth-app-unwrapped>   > Run with --scan to get full insights from a Build Scan (powered by Develocity).
modrinth-app-unwrapped>   > Get more help at https://help.gradle.org.
modrinth-app-unwrapped> warning: build failed, waiting for other jobs to finish...
```
