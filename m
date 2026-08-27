From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.idea: Profiler fails to attach
Date: Thu, 27 Aug 2026 00:21:42 +0000
Message-ID: <556868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556868
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The profiler isn't able to attach to the JVM when you try, it fails with a notification "Could not attach the profiler. The session might be too short for the profiler to be attached (X ms)."

IDEA uses a bundled version of jattach packed inside `idea/lib/intellij.profiler.asyncOne.jar`, it's dynamically linked so it fails to run on NixOS. I think we would need to unpack the jar, patchelf the binaries in the binaries subfolder, then repack it.

### Steps to reproduce

1) Run a project in IntelliJ (with Ultimate)
2) Try to attach profiler

### Expected behaviour

Profiler should attach and function fine

### Screenshots

https://github.com/user-attachments/assets/44cd51a5-8551-4b2d-9496-fa42f92919dd

### Relevant log output
```console
2026-08-26 19:19:28,515 [  31326]   INFO - #c.i.d.i.DebuggerSession - Listening to the connection, address: 'localhost:38971', transport: 'socket'
2026-08-26 19:19:28,812 [  31623]   INFO - #c.i.d.i.DebuggerSession - Connected to the target VM, address: 'localhost:38971', transport: 'socket'
2026-08-26 19:19:36,439 [  39250]   INFO - #c.i.p.u.a.AsyncProfilerProcess - attach profiler to running process: agent:/nix/store/5rf40pargw1cgfg47vwnafnd5nb05ljq-idea-2026.2.0.1/idea/lib/async-profiler/amd64/libasyncProfiler.so, options:start,jfr,event=wall,interval=10ms,jfrsync=profile,cstack=no,file=/home/sapphire/IdeaSnapshots/Main_2026_08_26_191936.jfr,log=/tmp/Main_2026_08_26_191936.jfr.log.txt,loglevel=DEBUG
2026-08-26 19:19:36,490 [  39301] SEVERE - #c.i.p.u.a.t.AsyncProfilerTroubleshooter - attach failed
Details: 

profiler options: start,jfr,event=wall,interval=10ms,jfrsync=profile,cstack=no,file=/home/sapphire/IdeaSnapshots/Main_2026_08_26_191936.jfr,log=/tmp/Main_2026_08_26_191936.jfr.log.txt,loglevel=DEBUG
communicator: com.intellij.profiler.ultimate.AttachedToAlreadyRunningProcessCommunicator@1b76e3de
possible reasons: short_session
additional output:
Could not start dynamically linked executable: /tmp/idea_jattach_temp_folder/jattach
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
com.intellij.openapi.diagnostic.RuntimeExceptionWithAttachments: attach failed
        at com.intellij.profiler.ultimate.async.troubleshooting.report.LogErrorAsyncProfilerErrorReporter.reportError(AsyncProfilerErrorReporter.kt:28)
        at com.intellij.profiler.ultimate.async.troubleshooting.AsyncProfilerTroubleshooter.analyzeAndReport(AsyncProfilerTroubleshooter.kt:43)
        at com.intellij.profiler.ultimate.async.AsyncProfilerProcess$Companion$attach$1.throwExceptionIfCouldNotAttach(AsyncProfilerProcess.kt:221)
        at com.intellij.profiler.ultimate.async.AsyncProfilerProcess$Companion$attach$1.run(AsyncProfilerProcess.kt:205)
        at com.intellij.openapi.progress.impl.CoreProgressManager.startTask(CoreProgressManager.java:569)
        at com.intellij.openapi.progress.impl.ProgressManagerImpl.startTask(ProgressManagerImpl.java:197)
        at com.intellij.openapi.progress.impl.CoreProgressManager.lambda$runProcessWithProgressAsynchronously$0(CoreProgressManager.java:620)
        at com.intellij.openapi.progress.impl.ProgressRunner.lambda$submit$3(ProgressRunner.java:285)
        at com.intellij.openapi.progress.ProgressManager.lambda$runProcess$0(ProgressManager.java:98)
        at com.intellij.openapi.progress.impl.CoreProgressManager.lambda$runProcess$1(CoreProgressManager.java:291)
        at com.intellij.platform.diagnostic.telemetry.helpers.TraceKt.use(trace.kt:44)
        at com.intellij.openapi.progress.impl.CoreProgressManager.lambda$runProcess$0(CoreProgressManager.java:290)
        at com.intellij.openapi.progress.impl.CoreProgressManager.lambda$executeProcessUnderProgress$0(CoreProgressManager.java:756)
        at com.intellij.openapi.progress.impl.CoreProgressManager.registerIndicatorAndRun(CoreProgressManager.java:832)
        at com.intellij.openapi.progress.impl.CoreProgressManager.computeUnderProgress(CoreProgressManager.java:788)
        at com.intellij.openapi.progress.impl.CoreProgressManager.executeProcessUnderProgress(CoreProgressManager.java:755)
        at com.intellij.openapi.progress.impl.ProgressManagerImpl.executeProcessUnderProgress(ProgressManagerImpl.java:87)
        at com.intellij.openapi.progress.impl.CoreProgressManager.runProcess(CoreProgressManager.java:271)
        at com.intellij.openapi.progress.ProgressManager.runProcess(ProgressManager.java:98)
        at com.intellij.openapi.progress.impl.ProgressRunner.lambda$submit$2(ProgressRunner.java:285)
        at com.intellij.openapi.progress.impl.ProgressRunner$ProgressRunnable.run(ProgressRunner.java:557)
        at com.intellij.openapi.progress.impl.ProgressRunner.lambda$launchTask$5(ProgressRunner.java:512)
        at com.intellij.concurrency.ThreadContext.installThreadContext(threadContext.kt:307)
        at com.intellij.openapi.progress.impl.ProgressRunner.lambda$launchTask$4(ProgressRunner.java:511)
        at com.intellij.util.concurrency.ChildContext$runInChildContext$1.invoke(propagation.kt:193)
        at com.intellij.util.concurrency.ChildContext$runInChildContext$1.invoke(propagation.kt:193)
        at com.intellij.util.concurrency.ChildContext.runInChildContext(propagation.kt:199)
        at com.intellij.util.concurrency.ChildContext.runInChildContext(propagation.kt:193)
        at com.intellij.openapi.progress.impl.ProgressRunner.lambda$launchTask$3(ProgressRunner.java:508)
        at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1090)
        at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:614)
        at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1.run(Executors.java:649)
        at java.base/java.lang.Thread.run(Thread.java:1474)
2026-08-26 19:19:36,491 [  39302] SEVERE - #c.i.p.u.a.t.AsyncProfilerTroubleshooter - IntelliJ IDEA 2026.2.0.1  Build #IU-262.8665.337
2026-08-26 19:19:36,491 [  39302] SEVERE - #c.i.p.u.a.t.AsyncProfilerTroubleshooter - JDK: 25.0.4; VM: OpenJDK 64-Bit Server VM; Vendor: JetBrains s.r.o.
2026-08-26 19:19:36,491 [  39302] SEVERE - #c.i.p.u.a.t.AsyncProfilerTroubleshooter - OS: Linux
2026-08-26 19:19:36,495 [  39306] SEVERE - #c.i.p.u.a.t.AsyncProfilerTroubleshooter - Plugin to blame: Java version: 262.8665.337
2026-08-26 19:19:36,799 [  39610]   INFO - #c.i.w.i.i.j.s.JpsGlobalModelSynchronizerImpl - Saving global entities com.intellij.platform.workspace.jps.entities.SdkEntity to files
2026-08-26 19:19:36,804 [  39615]   INFO - #c.i.w.i.i.j.s.JpsGlobalModelSynchronizerImpl - Saving global entities com.intellij.platform.workspace.jps.entities.LibraryEntity to files
2026-08-26 19:19:36,808 [  39619]   INFO - #c.i.d.d.DataSourceStorageShared$Prj - Attempting to return empty stored state
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8-zen1, NixOS, 26.11 (Zokor), 26.11.20260816.e5bdc4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/rd49sb5is1wap50ifnlm5amjpabwbdk1-source`

### Notify maintainers

@gytis-ivaskevicius @tymscar @leona-ya @theCapypara @jamesward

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
GitHub: https://github.com/NixOS/nixpkgs/issues/556868
