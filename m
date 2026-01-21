From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: digital
Date: Wed, 21 Jan 2026 06:45:12 +0000
Message-ID: <481479.c3776452951@nixpkgs.nixlore.dev>
In-Reply-To: <481479@nixpkgs.nixlore.dev>
References: <481479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481479#issuecomment-3776452951
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you also paste the contents of /nix/var/nix/builds/nix-build-digital-0.31.drv-0/b/source/target/surefire-reports, as your logs suggest, to see if there is more information there?
```
$ cat /nix/var/nix/builds/nix-build-digital-0.31.drv-0/b/source/target/surefire-reports/2026-01-21T06-38-15_317-jvmRun1.dump
# Created at 2026-01-21T06:38:15.631
System.exit() or native command error interrupted process checker.
java.lang.IllegalStateException: Cannot use PPID 53832 process information. Going to use NOOP events.
	at org.apache.maven.surefire.booter.PpidChecker.checkProcessInfo(PpidChecker.java:155)
	at org.apache.maven.surefire.booter.PpidChecker.isProcessAlive(PpidChecker.java:124)
	at org.apache.maven.surefire.booter.ForkedBooter$2.run(ForkedBooter.java:214)
	at java.base/java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:572)
	at java.base/java.util.concurrent.FutureTask.runAndReset(FutureTask.java:358)
	at java.base/java.util.concurrent.ScheduledThreadPoolExecutor$ScheduledFutureTask.run(ScheduledThreadPoolExecutor.java:305)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
	at java.base/java.lang.Thread.run(Thread.java:1583)
```
```
$ cat /nix/var/nix/builds/nix-build-digital-0.31.drv-0/b/source/target/surefire-reports/2026-01-21T06-38-15_317.dumpstream
# Created at 2026-01-21T06:38:15.603
java.lang.instrument.IllegalClassFormatException: Error while instrumenting sun/util/resources/cldr/provider/CLDRLocaleDataMetaInfo.

# Created at 2026-01-21T06:38:15.603
	at org.jacoco.agent.rt.internal_035b120.CoverageTransformer.transform(CoverageTransformer.java:93)

# Created at 2026-01-21T06:38:15.603
	at java.instrument/java.lang.instrument.ClassFileTransformer.transform(ClassFileTransformer.java:244)

# Created at 2026-01-21T06:38:15.603
	at java.instrument/sun.instrument.TransformerManager.transform(TransformerManager.java:188)

# Created at 2026-01-21T06:38:15.603
	at java.instrument/sun.instrument.InstrumentationImpl.transform(InstrumentationImpl.java:610)

# Created at 2026-01-21T06:38:15.603
	at java.base/java.lang.ClassLoader.defineClass2(Native Method)

# Created at 2026-01-21T06:38:15.603
	at java.base/java.lang.ClassLoader.defineClass(ClassLoader.java:1118)

# Created at 2026-01-21T06:38:15.603
	at java.base/java.security.SecureClassLoader.defineClass(SecureClassLoader.java:182)

# Created at 2026-01-21T06:38:15.603
	at java.base/jdk.internal.loader.BuiltinClassLoader.defineClass(BuiltinClassLoader.java:821)

# Created at 2026-01-21T06:38:15.604
	at java.base/jdk.internal.loader.BuiltinClassLoader.findClassInModuleOrNull(BuiltinClassLoader.java:741)

# Created at 2026-01-21T06:38:15.604
	at java.base/jdk.internal.loader.BuiltinClassLoader.findClass(BuiltinClassLoader.java:621)

# Created at 2026-01-21T06:38:15.604
	at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:638)

# Created at 2026-01-21T06:38:15.604
	at java.base/java.lang.Class.forName(Class.java:625)

# Created at 2026-01-21T06:38:15.604
	at java.base/java.lang.Class.forName(Class.java:600)

# Created at 2026-01-21T06:38:15.604
	at java.base/java.util.ServiceLoader.loadProvider(ServiceLoader.java:859)

# Created at 2026-01-21T06:38:15.604
	at java.base/java.util.ServiceLoader$ModuleServicesLookupIterator.hasNext(ServiceLoader.java:1084)

# Created at 2026-01-21T06:38:15.604
	at java.base/java.util.ServiceLoader$2.hasNext(ServiceLoader.java:1309)

# Created at 2026-01-21T06:38:15.604
	at java.base/java.util.ServiceLoader$3.hasNext(ServiceLoader.java:1393)

# Created at 2026-01-21T06:38:15.604
	at java.base/sun.util.cldr.CLDRLocaleProviderAdapter.lambda$new$0(CLDRLocaleProviderAdapter.java:84)

# Created at 2026-01-21T06:38:15.604
	at java.base/java.security.AccessController.doPrivileged(AccessController.java:571)

# Created at 2026-01-21T06:38:15.604
	at java.base/sun.util.cldr.CLDRLocaleProviderAdapter.<init>(CLDRLocaleProviderAdapter.java:83)

# Created at 2026-01-21T06:38:15.604
	at java.base/jdk.internal.reflect.DirectConstructorHandleAccessor.newInstance(DirectConstructorHandleAccessor.java:62)

# Created at 2026-01-21T06:38:15.605
	at java.base/java.lang.reflect.Constructor.newInstanceWithCaller(Constructor.java:502)

# Created at 2026-01-21T06:38:15.605
	at java.base/java.lang.reflect.Constructor.newInstance(Constructor.java:486)

# Created at 2026-01-21T06:38:15.605
	at java.base/sun.util.locale.provider.LocaleProviderAdapter.forType(LocaleProviderAdapter.java:194)

# Created at 2026-01-21T06:38:15.605
	at java.base/sun.util.locale.provider.LocaleProviderAdapter.findAdapter(LocaleProviderAdapter.java:293)

# Created at 2026-01-21T06:38:15.605
	at java.base/sun.util.locale.provider.LocaleProviderAdapter.getAdapter(LocaleProviderAdapter.java:264)

# Created at 2026-01-21T06:38:15.605
	at java.base/java.text.NumberFormat.getInstance(NumberFormat.java:963)

# Created at 2026-01-21T06:38:15.605
	at java.base/java.text.NumberFormat.getNumberInstance(NumberFormat.java:518)

# Created at 2026-01-21T06:38:15.605
	at java.base/java.util.Scanner.useLocale(Scanner.java:1278)

# Created at 2026-01-21T06:38:15.605
	at java.base/java.util.Scanner.<init>(Scanner.java:547)

# Created at 2026-01-21T06:38:15.606
	at java.base/java.util.Scanner.<init>(Scanner.java:600)

# Created at 2026-01-21T06:38:15.606
	at java.base/java.util.Scanner.<init>(Scanner.java:586)

# Created at 2026-01-21T06:38:15.606
	at org.apache.maven.surefire.booter.PpidChecker$ProcessInfoConsumer.execute(PpidChecker.java:353)

# Created at 2026-01-21T06:38:15.606
	at org.apache.maven.surefire.booter.PpidChecker.unix(PpidChecker.java:190)

# Created at 2026-01-21T06:38:15.606
	at org.apache.maven.surefire.booter.PpidChecker.isProcessAlive(PpidChecker.java:123)

# Created at 2026-01-21T06:38:15.606
	at org.apache.maven.surefire.booter.ForkedBooter$2.run(ForkedBooter.java:214)

# Created at 2026-01-21T06:38:15.606
	at java.base/java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:572)

# Created at 2026-01-21T06:38:15.606
	at java.base/java.util.concurrent.FutureTask.runAndReset(FutureTask.java:358)

# Created at 2026-01-21T06:38:15.606
	at java.base/java.util.concurrent.ScheduledThreadPoolExecutor$ScheduledFutureTask.run(ScheduledThreadPoolExecutor.java:305)

# Created at 2026-01-21T06:38:15.606
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)

# Created at 2026-01-21T06:38:15.606
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)

# Created at 2026-01-21T06:38:15.606
	at java.base/java.lang.Thread.run(Thread.java:1583)

# Created at 2026-01-21T06:38:15.607
Caused by: java.io.IOException: Error while instrumenting sun/util/resources/cldr/provider/CLDRLocaleDataMetaInfo.

# Created at 2026-01-21T06:38:15.607
	at org.jacoco.agent.rt.internal_035b120.core.instr.Instrumenter.instrumentError(Instrumenter.java:158)

# Created at 2026-01-21T06:38:15.607
	at org.jacoco.agent.rt.internal_035b120.core.instr.Instrumenter.instrument(Instrumenter.java:108)

# Created at 2026-01-21T06:38:15.607
	at org.jacoco.agent.rt.internal_035b120.CoverageTransformer.transform(CoverageTransformer.java:91)

# Created at 2026-01-21T06:38:15.607
	... 41 more

# Created at 2026-01-21T06:38:15.607
Caused by: java.lang.IllegalArgumentException: Unsupported class file major version 65

# Created at 2026-01-21T06:38:15.607
	at org.jacoco.agent.rt.internal_035b120.asm.ClassReader.<init>(ClassReader.java:195)

# Created at 2026-01-21T06:38:15.607
	at org.jacoco.agent.rt.internal_035b120.asm.ClassReader.<init>(ClassReader.java:176)

# Created at 2026-01-21T06:38:15.607
	at org.jacoco.agent.rt.internal_035b120.asm.ClassReader.<init>(ClassReader.java:162)

# Created at 2026-01-21T06:38:15.607
	at org.jacoco.agent.rt.internal_035b120.core.internal.instr.InstrSupport.classReaderFor(InstrSupport.java:279)

# Created at 2026-01-21T06:38:15.608
	at org.jacoco.agent.rt.internal_035b120.core.instr.Instrumenter.instrument(Instrumenter.java:74)

# Created at 2026-01-21T06:38:15.608
	at org.jacoco.agent.rt.internal_035b120.core.instr.Instrumenter.instrument(Instrumenter.java:106)

# Created at 2026-01-21T06:38:15.608
	... 42 more
```
