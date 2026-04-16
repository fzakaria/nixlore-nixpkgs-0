From: "praseodym" <praseodym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: corretto25: jspawnhelper missing executable bit
Date: Thu, 16 Apr 2026 14:19:46 +0000
Message-ID: <510605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510605
X-GitHub-Login: praseodym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

In the `corretto25` package, jspawnhelper is not executable:
```
> ls -la /nix/store/s0br31gw105n3bj94i0sq9dviizwx3ll-corretto25-25.0.1.9.1/lib/corretto/lib/jspawnhelper
-r--r--r-- 2 root root 29296  1 jan  1970 /nix/store/s0br31gw105n3bj94i0sq9dviizwx3ll-corretto25-25.0.1.9.1/lib/corretto/lib/jspawnhelper
```
However, in the `jdk25_headless` package it is executable:
```
> ls -la /nix/store/615jk11c5h9fg2cq6klyw62rdawwhafa-openjdk-headless-25.0.2+10/lib/openjdk/lib/jspawnhelper
-r-xr-xr-x 2 root root 29328  1 jan  1970 /nix/store/615jk11c5h9fg2cq6klyw62rdawwhafa-openjdk-headless-25.0.2+10/lib/openjdk/lib/jspawnhelper
```
This missing executable bit seem to be the cause of `org.gradle.process.ProcessExecutionException: A problem occurred starting process 'Gradle build daemon'` and `posix_spawn failed, error: 13 (Permission denied)` errors when using Gradle with `corretto25` in Java projects. Using `jdk25_headless` works fine.

### Steps to reproduce

Execute `nix-shell -I nixpkgs=channel:nixos-unstable -p corretto25 gradle_9 --run 'gradle --stacktrace --debug'`

### Expected behaviour

Gradle runs correctly, like it does with `nix-shell -I nixpkgs=channel:nixos-unstable -p jdk25_headless gradle_9 --run gradle`

### Screenshots

_No response_

### Relevant log output
```console
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] FAILURE: Build failed with an exception.
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] * What went wrong:
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] A problem occurred starting process 'Gradle build daemon'
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] * Try:
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] > Run with --scan to get full insights from a Build Scan (powered by Develocity).
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] > Get more help at https://help.gradle.org.
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] * Exception is:
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] org.gradle.process.ProcessExecutionException: A problem occurred starting process 'Gradle build daemon'
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at org.gradle.process.internal.DefaultExecHandle.execExceptionFor(DefaultExecHandle.java:245)
2026-04-16T16:18:18.149+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at org.gradle.process.internal.DefaultExecHandle.setEndStateInfo(DefaultExecHandle.java:222)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at org.gradle.process.internal.DefaultExecHandle.failed(DefaultExecHandle.java:412)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at org.gradle.process.internal.ExecHandleRunner.lambda$run$3(ExecHandleRunner.java:181)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at org.gradle.internal.operations.CurrentBuildOperationRef.with(CurrentBuildOperationRef.java:84)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at org.gradle.process.internal.ExecHandleRunner.run(ExecHandleRunner.java:180)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at org.gradle.internal.concurrent.ExecutorPolicy$CatchAndRecordFailures.onExecute(ExecutorPolicy.java:64)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at org.gradle.internal.concurrent.AbstractManagedExecutor$1.run(AbstractManagedExecutor.java:47)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1090)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:614)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at java.base/java.lang.Thread.run(Thread.java:1474)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] Caused by: net.rubygrapefruit.platform.NativeException: Could not start '/nix/store/xr829czdhjxks6f6fvyg3b8whxswj1kq-corretto25-25.0.1.9.1/lib/corretto/bin/java'
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at net.rubygrapefruit.platform.internal.DefaultProcessLauncher.start(DefaultProcessLauncher.java:27)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at net.rubygrapefruit.platform.internal.WrapperProcessLauncher.start(WrapperProcessLauncher.java:36)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at org.gradle.process.internal.ExecHandleRunner.startProcess(ExecHandleRunner.java:201)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at org.gradle.process.internal.ExecHandleRunner.lambda$run$0(ExecHandleRunner.java:159)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at org.gradle.internal.operations.CurrentBuildOperationRef.with(CurrentBuildOperationRef.java:84)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at org.gradle.process.internal.ExecHandleRunner.run(ExecHandleRunner.java:158)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   ... 5 more
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] Caused by: java.io.IOException: Cannot run program "/nix/store/xr829czdhjxks6f6fvyg3b8whxswj1kq-corretto25-25.0.1.9.1/lib/corretto/bin/java" (in directory "/home/mark/.gradle/daemon/9.4.1"): posix_spawn failed, error: 13 (Permission denied)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] Possible reasons:
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Spawn helper ran into JDK version mismatch
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Spawn helper ran into unexpected internal error
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Spawn helper was terminated by another process
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] Possible solutions:
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Restart JVM, especially after in-place JDK updates
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Check system logs for JDK-related errors
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Re-install JDK to fix permission/versioning problems
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Switch to legacy launch mechanism with -Djdk.lang.Process.launchMechanism=FORK
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1112)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1046)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at net.rubygrapefruit.platform.internal.DefaultProcessLauncher.start(DefaultProcessLauncher.java:25)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   ... 10 more
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] Caused by: java.io.IOException: posix_spawn failed, error: 13 (Permission denied)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] Possible reasons:
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Spawn helper ran into JDK version mismatch
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Spawn helper ran into unexpected internal error
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Spawn helper was terminated by another process
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter] Possible solutions:
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Restart JVM, especially after in-place JDK updates
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Check system logs for JDK-related errors
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Re-install JDK to fix permission/versioning problems
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   - Switch to legacy launch mechanism with -Djdk.lang.Process.launchMechanism=FORK
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at java.base/java.lang.ProcessImpl.forkAndExec(Native Method)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at java.base/java.lang.ProcessImpl.<init>(ProcessImpl.java:300)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at java.base/java.lang.ProcessImpl.start(ProcessImpl.java:231)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1078)
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]   ... 12 more
2026-04-16T16:18:18.150+0200 [ERROR] [org.gradle.internal.buildevents.BuildExceptionReporter]
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11, NixOS, 25.11 (Xantusia), 25.11.20260413.7e495b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/74cc2id747d3rgf9hg4d6ip1xqf6p88h-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510605
