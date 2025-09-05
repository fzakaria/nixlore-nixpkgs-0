From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weasis: 4.6.2 -> 4.6.3; add support for aarch64-darwin and aarch64-linux
Date: Fri, 05 Sep 2025 17:05:08 +0000
Message-ID: <435242.c3259154283@nixpkgs.nixlore.dev>
In-Reply-To: <435242@nixpkgs.nixlore.dev>
References: <435242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435242#issuecomment-3259154283
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During the builds, I noticed that a java exception about `/usr/bin/codesign` not being permitted.

Details
```
weasis-x86_64-darwin> [16:05:41.106] java.io.IOException: Cannot run program "/usr/bin/codesign": error=1, Operation not permitted
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1110)
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1044)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.Executor.execute(Executor.java:119)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.Executor.executeExpectSuccess(Executor.java:87)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.IOUtils.exec(IOUtils.java:125)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.MacAppImageBuilder.lambda$signAppBundle$2(MacAppImageBuilder.java:829)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:186)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ReferencePipeline$2$1.accept(ReferencePipeline.java:197)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ReferencePipeline$15$1.accept(ReferencePipeline.java:581)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ReferencePipeline$3$1.accept(ReferencePipeline.java:215)
weasis-x86_64-darwin> 	at java.base/java.util.Iterator.forEachRemaining(Iterator.java:133)
weasis-x86_64-darwin> 	at java.base/java.util.Spliterators$IteratorSpliterator.forEachRemaining(Spliterators.java:1939)
weasis-x86_64-darwin> 	at java.base/java.util.stream.AbstractPipeline.copyInto(AbstractPipeline.java:570)
weasis-x86_64-darwin> 	at java.base/java.util.stream.AbstractPipeline.wrapAndCopyInto(AbstractPipeline.java:560)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ForEachOps$ForEachOp.evaluateSequential(ForEachOps.java:153)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.evaluateSequential(ForEachOps.java:176)
weasis-x86_64-darwin> 	at java.base/java.util.stream.AbstractPipeline.evaluate(AbstractPipeline.java:265)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ReferencePipeline.forEach(ReferencePipeline.java:636)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.MacAppImageBuilder.signAppBundle(MacAppImageBuilder.java:808)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.MacAppImageBuilder.doSigning(MacAppImageBuilder.java:423)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.MacAppImageBuilder.prepareApplicationFiles(MacAppImageBuilder.java:365)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.AppImageBundler.createAppBundle(AppImageBundler.java:189)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.AppImageBundler.execute(AppImageBundler.java:93)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.Arguments.generateBundle(Arguments.java:707)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.Arguments.processArguments(Arguments.java:554)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.main.Main.execute(Main.java:92)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.main.Main.main(Main.java:53)
weasis-x86_64-darwin> Caused by: java.io.IOException: error=1, Operation not permitted
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessImpl.forkAndExec(Native Method)
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessImpl.<init>(ProcessImpl.java:290)
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessImpl.start(ProcessImpl.java:221)
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1076)
weasis-x86_64-darwin> 	... 26 more
weasis-x86_64-darwin> [16:05:41.150] java.io.IOException: Cannot run program "/usr/bin/codesign": error=1, Operation not permitted
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1110)
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1044)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.Executor.execute(Executor.java:119)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.Executor.executeExpectSuccess(Executor.java:87)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.IOUtils.exec(IOUtils.java:125)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.MacAppImageBuilder.lambda$signAppBundle$2(MacAppImageBuilder.java:829)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:186)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ReferencePipeline$2$1.accept(ReferencePipeline.java:197)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ReferencePipeline$15$1.accept(ReferencePipeline.java:581)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ReferencePipeline$3$1.accept(ReferencePipeline.java:215)
weasis-x86_64-darwin> 	at java.base/java.util.Iterator.forEachRemaining(Iterator.java:133)
weasis-x86_64-darwin> 	at java.base/java.util.Spliterators$IteratorSpliterator.forEachRemaining(Spliterators.java:1939)
weasis-x86_64-darwin> 	at java.base/java.util.stream.AbstractPipeline.copyInto(AbstractPipeline.java:570)
weasis-x86_64-darwin> 	at java.base/java.util.stream.AbstractPipeline.wrapAndCopyInto(AbstractPipeline.java:560)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ForEachOps$ForEachOp.evaluateSequential(ForEachOps.java:153)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.evaluateSequential(ForEachOps.java:176)
weasis-x86_64-darwin> 	at java.base/java.util.stream.AbstractPipeline.evaluate(AbstractPipeline.java:265)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ReferencePipeline.forEach(ReferencePipeline.java:636)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.MacAppImageBuilder.signAppBundle(MacAppImageBuilder.java:808)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.MacAppImageBuilder.doSigning(MacAppImageBuilder.java:423)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.MacAppImageBuilder.prepareApplicationFiles(MacAppImageBuilder.java:365)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.AppImageBundler.createAppBundle(AppImageBundler.java:189)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.AppImageBundler.execute(AppImageBundler.java:93)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.Arguments.generateBundle(Arguments.java:707)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.Arguments.processArguments(Arguments.java:554)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.main.Main.execute(Main.java:92)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.main.Main.main(Main.java:53)
weasis-x86_64-darwin> Caused by: java.io.IOException: error=1, Operation not permitted
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessImpl.forkAndExec(Native Method)
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessImpl.<init>(ProcessImpl.java:290)
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessImpl.start(ProcessImpl.java:221)
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1076)
weasis-x86_64-darwin> 	... 26 more
weasis-x86_64-darwin> [16:05:41.156] jdk.jpackage.internal.PackagerException: java.io.IOException: Cannot run program "/usr/bin/codesign": error=1, Operation not permitted
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.AppImageBundler.execute(AppImageBundler.java:98)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.Arguments.generateBundle(Arguments.java:707)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.Arguments.processArguments(Arguments.java:554)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.main.Main.execute(Main.java:92)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.main.Main.main(Main.java:53)
weasis-x86_64-darwin> Caused by: java.io.IOException: Cannot run program "/usr/bin/codesign": error=1, Operation not permitted
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1110)
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1044)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.Executor.execute(Executor.java:119)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.Executor.executeExpectSuccess(Executor.java:87)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.IOUtils.exec(IOUtils.java:125)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.MacAppImageBuilder.lambda$signAppBundle$2(MacAppImageBuilder.java:829)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:186)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ReferencePipeline$2$1.accept(ReferencePipeline.java:197)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ReferencePipeline$15$1.accept(ReferencePipeline.java:581)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ReferencePipeline$3$1.accept(ReferencePipeline.java:215)
weasis-x86_64-darwin> 	at java.base/java.util.Iterator.forEachRemaining(Iterator.java:133)
weasis-x86_64-darwin> 	at java.base/java.util.Spliterators$IteratorSpliterator.forEachRemaining(Spliterators.java:1939)
weasis-x86_64-darwin> 	at java.base/java.util.stream.AbstractPipeline.copyInto(AbstractPipeline.java:570)
weasis-x86_64-darwin> 	at java.base/java.util.stream.AbstractPipeline.wrapAndCopyInto(AbstractPipeline.java:560)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ForEachOps$ForEachOp.evaluateSequential(ForEachOps.java:153)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.evaluateSequential(ForEachOps.java:176)
weasis-x86_64-darwin> 	at java.base/java.util.stream.AbstractPipeline.evaluate(AbstractPipeline.java:265)
weasis-x86_64-darwin> 	at java.base/java.util.stream.ReferencePipeline.forEach(ReferencePipeline.java:636)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.MacAppImageBuilder.signAppBundle(MacAppImageBuilder.java:808)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.MacAppImageBuilder.doSigning(MacAppImageBuilder.java:423)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.MacAppImageBuilder.prepareApplicationFiles(MacAppImageBuilder.java:365)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.AppImageBundler.createAppBundle(AppImageBundler.java:189)
weasis-x86_64-darwin> 	at jdk.jpackage/jdk.jpackage.internal.AppImageBundler.execute(AppImageBundler.java:93)
weasis-x86_64-darwin> 	... 4 more
weasis-x86_64-darwin> Caused by: java.io.IOException: error=1, Operation not permitted
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessImpl.forkAndExec(Native Method)
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessImpl.<init>(ProcessImpl.java:290)
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessImpl.start(ProcessImpl.java:221)
weasis-x86_64-darwin> 	at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1076)
weasis-x86_64-darwin> 	... 26 more
```
This doesn't seem to affect the build, but perhaps something for later?
