From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gradle_(8|9): `aarch64-darwin` packages that depend on gradle fail to build
Date: Sat, 31 Oct 2026 18:29:58 +0000
Message-ID: <581487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581487
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

If a package depends on `gradle` to build, it is likely to fail with sandbox enabled (`relaxed` or `true`). Gradle client requires outgoing connections to daemon on `localhost: 49581`. Gradle was updated recently as part of #577697, but rebuilds of java apps before this was merged to master would fail as well.

~~Workaround is to add this to `sandboxProfile`~~ (use: https://github.com/NixOS/nixpkgs/issues/581487#issuecomment-6548899958)

```
  sandboxProfile = ''
    (allow network-outbound (local ip))
  '';
```


### Steps to reproduce

`nix build --option sandbox true github:nixos/nixpkgs/87a263a93afcfe69a0c4709723c4fc20667bcc88#ghidra`

`nix build --option sandbox relaxed github:nixos/nixpkgs/87a263a93afcfe69a0c4709723c4fc20667bcc88#groovy-language-server`

* note: may need to append `--rebuild` switch

### Minimal reproducer

```nix

```

### Expected behaviour

Package(s) should build with sandbox enabled

### Screenshots

_No response_

### Relevant log output

```console
Welcome to Gradle 8.14.6!

Here are the highlights of this release:
 - Java 24 support
 - GraalVM Native Image toolchain selection
 - Enhancements to test reporting
 - Build Authoring improvements

For more details see https://docs.gradle.org/8.14.6/release-notes.html

To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.14.6/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.

FAILURE: Build failed with an exception.

* What went wrong:
Could not connect to the Gradle daemon.
Daemon uid: 13b7d968-b032-44ce-bb52-bec7fb838c00 with diagnostics:
Daemon pid: 15124
  log file: /nix/var/nix/builds/nix-14994-1551226273/tmp.DdHogYC5Rl/daemon/8.14.6/daemon-15124.out.log
----- Last 20 lines from daemon log file - daemon-15124.out.log -----
2026-10-31T17:50:14.675+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Ignoring remote address on loopback interface /fe80:0:0:0:0:0:0:1%lo0
2026-10-31T17:50:14.675+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /0:0:0:0:0:0:0:1%lo0
2026-10-31T17:50:14.676+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /127.0.0.1
2026-10-31T17:50:14.688+0000 [INFO] [org.gradle.launcher.daemon.server.Daemon] start() called on daemon - DefaultDaemonContext[uid=13b7d968-b032-44ce-bb52-bec7fb838c00,javaHome=/nix/store/xr0h7rmm6a91nnsrsyp9xa5wnsb9qh70-zulu-ca-jdk-21.0.11/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-14994-1551226273/tmp.DdHogYC5Rl/daemon,pid=15124,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-14994-1551226273/tmp.gbudpp7dcG/keystore,-Djavax.net.ssl.trustStorePassword=NZ3X7LC2KZ54ANQZ,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-10-31T17:50:14.693+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [9a4671a2-5ea9-4917-a70e-ad298e82f4f6 port:50962, addresses:[localhost/127.0.0.1]].
2026-10-31T17:50:14.695+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Sat Oct 31 17:50:14 UTC 2026, with address: [9a4671a2-5ea9-4917-a70e-ad298e82f4f6 port:50962, addresses:[localhost/127.0.0.1]]
2026-10-31T17:50:14.695+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [9a4671a2-5ea9-4917-a70e-ad298e82f4f6 port:50962, addresses:[localhost/127.0.0.1]]
2026-10-31T17:50:14.695+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=13b7d968-b032-44ce-bb52-bec7fb838c00,javaHome=/nix/store/xr0h7rmm6a91nnsrsyp9xa5wnsb9qh70-zulu-ca-jdk-21.0.11/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-14994-1551226273/tmp.DdHogYC5Rl/daemon,pid=15124,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-14994-1551226273/tmp.gbudpp7dcG/keystore,-Djavax.net.ssl.trustStorePassword=NZ3X7LC2KZ54ANQZ,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-10-31T17:50:14.695+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [9a4671a2-5ea9-4917-a70e-ad298e82f4f6 port:50962, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=13b7d968-b032-44ce-bb52-bec7fb838c00,javaHome=/nix/store/xr0h7rmm6a91nnsrsyp9xa5wnsb9qh70-zulu-ca-jdk-21.0.11/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-14994-1551226273/tmp.DdHogYC5Rl/daemon,pid=15124,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-14994-1551226273/tmp.gbudpp7dcG/keystore,-Djavax.net.ssl.trustStorePassword=NZ3X7LC2KZ54ANQZ,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-10-31T17:50:14.697+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-10-31T17:50:14.698+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-10-31T17:50:14.699+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-10-31T17:50:14.700+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-10-31T17:50:14.700+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-10-31T17:50:14.701+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-10-31T17:50:14.701+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-10-31T17:50:14.701+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-10-31T17:50:14.704+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-10-31T17:50:14.704+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-10-31T17:50:14.704+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----
```

### Additional context

Build attempts of same package using previous commits fail, so I agree with this comment, https://github.com/NixOS/nixpkgs/pull/577697#issuecomment-6396650753. Ghidra has historically built on this platform without any issue [1]:

```
❌ (master@20261031) nix build --option sandbox true github:nixos/nixpkgs/87a263a93afcfe69a0c4709723c4fc20667bcc88#ghidra
❌ (master@20261025) nix build --option sandbox true github:nixos/nixpkgs/40049b3c40c744bc76dfd8988c3fd4e130df56cb#ghidra --rebuild
❌ (master@20260906) nix build --option sandbox true github:nixos/nixpkgs/bdc7cc88ea9323b2b0e12eac3dedd74d17bd8f98#ghidra --rebuild
```

[1] https://hydra.nixos.org/job/nixpkgs/unstable/ghidra.aarch64-darwin

---

Additional logs w/ `--stacktrace` added to `gradleFlags`:

```
...
----- End of the daemon log -----

	at org.gradle.launcher.daemon.client.DefaultDaemonConnector.connectToDaemonWithId(DefaultDaemonConnector.java:259)
	at org.gradle.launcher.daemon.client.DefaultDaemonConnector.doStartDaemon(DefaultDaemonConnector.java:224)
	at org.gradle.launcher.daemon.client.DefaultDaemonConnector.startSingleUseDaemon(DefaultDaemonConnector.java:244)
	at org.gradle.launcher.daemon.client.SingleUseDaemonClient.execute(SingleUseDaemonClient.java:60)
	at org.gradle.launcher.daemon.client.SingleUseDaemonClient.execute(SingleUseDaemonClient.java:37)
	at org.gradle.launcher.cli.RunBuildAction.run(RunBuildAction.java:56)
	at org.gradle.internal.Actions$RunnableActionAdapter.execute(Actions.java:167)
	at org.gradle.launcher.cli.DefaultCommandLineActionFactory$ParseAndBuildAction.execute(DefaultCommandLineActionFactory.java:276)
	at org.gradle.launcher.cli.DefaultCommandLineActionFactory$ParseAndBuildAction.execute(DefaultCommandLineActionFactory.java:240)
	at org.gradle.launcher.cli.DebugLoggerWarningAction.execute(DebugLoggerWarningAction.java:74)
	at org.gradle.launcher.cli.DebugLoggerWarningAction.execute(DebugLoggerWarningAction.java:30)
	at org.gradle.launcher.cli.WelcomeMessageAction.execute(WelcomeMessageAction.java:97)
	at org.gradle.launcher.cli.WelcomeMessageAction.execute(WelcomeMessageAction.java:40)
	at org.gradle.launcher.cli.NativeServicesInitializingAction.execute(NativeServicesInitializingAction.java:50)
	at org.gradle.launcher.cli.NativeServicesInitializingAction.execute(NativeServicesInitializingAction.java:27)
	at org.gradle.launcher.cli.ExceptionReportingAction.execute(ExceptionReportingAction.java:42)
	at org.gradle.launcher.cli.ExceptionReportingAction.execute(ExceptionReportingAction.java:27)
	at org.gradle.launcher.cli.DefaultCommandLineActionFactory$WithLogging.execute(DefaultCommandLineActionFactory.java:389)
	at org.gradle.launcher.Main.doAction(Main.java:35)
	at org.gradle.launcher.bootstrap.EntryPoint.run(EntryPoint.java:53)
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:104)
	at java.base/java.lang.reflect.Method.invoke(Method.java:565)
	at org.gradle.launcher.bootstrap.ProcessBootstrap.runNoExit(ProcessBootstrap.java:72)
	at org.gradle.launcher.bootstrap.ProcessBootstrap.run(ProcessBootstrap.java:39)
	at org.gradle.launcher.GradleMain.main(GradleMain.java:26)
Caused by: org.gradle.internal.remote.internal.ConnectException: Could not connect to server [7ae95258-3b44-4127-ae1c-124d4b892775 port:49581, addresses:[/127.0.0.1]]. Tried addresses: [/127.0.0.1].
	at org.gradle.internal.remote.internal.inet.TcpOutgoingConnector.connect(TcpOutgoingConnector.java:80)
	at org.gradle.launcher.daemon.client.DefaultDaemonConnector.connectToDaemon(DefaultDaemonConnector.java:271)
	at org.gradle.launcher.daemon.client.DefaultDaemonConnector.connectToDaemonWithId(DefaultDaemonConnector.java:257)
	... 24 more
Caused by: java.net.SocketException: Operation not permitted
	at java.base/sun.nio.ch.Net.connect0(Native Method)
	at java.base/sun.nio.ch.Net.connect(Net.java:546)
	at java.base/sun.nio.ch.Net.connect(Net.java:553)
	at java.base/sun.nio.ch.SocketChannelImpl.blockingConnect(SocketChannelImpl.java:1307)
	at java.base/sun.nio.ch.SocketAdaptor.connect(SocketAdaptor.java:106)
	at org.gradle.internal.remote.internal.inet.TcpOutgoingConnector.tryConnect(TcpOutgoingConnector.java:93)
	at org.gradle.internal.remote.internal.inet.TcpOutgoingConnector.connect(TcpOutgoingConnector.java:67)
	... 26 more
```

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/czb28i7a1wgf8bhd94yrv6ljlmqv8c03-source`

### Notify maintainers

@NixOS/java 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/581487
