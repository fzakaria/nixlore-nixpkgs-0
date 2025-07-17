From: "sbancuz" <sbancuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sbt: wrong jre version + can't override jdk path
Date: Thu, 17 Jul 2025 15:56:45 +0000
Message-ID: <426133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426133
X-GitHub-Login: sbancuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The package seems to load some java 21 functions. Overwriting the java home and command line options didn't do anything.

What worked was to remove the share/sbt/conf file (it was empty anyway) and now the correct java versions are being picked up

### Steps to reproduce
```bash
sbt
```
It crashes because it's trying to use java 21 stuff
```
          JAVA_HOME = "${pkgs.jdk11}/lib/openjdk";
	  SBT_OPTS = "-Djava.home=${pkgs.jdk11}/lib/openjdk";
```
I have this variables set to try forcing the correct java version to use.
```bash
❯ sbt
This command is not for general use and should only be run as the result of a call to
ProcessBuilder.start() or Runtime.exec() in a java application
This command is not for general use and should only be run as the result of a call to
ProcessBuilder.start() or Runtime.exec() in a java application
Jul 17, 2025 5:39:43 PM org.jline.utils.Log logr
WARNING: Unable to create a system terminal, creating a dumb terminal (enable debug logging for more information)
[info] welcome to sbt 1.6.0 (N/A Java 21.0.7)
java.lang.ExceptionInInitializerError
        at java.base/jdk.internal.icu.text.NormalizerBase$NFKDMode.getNormalizer2(NormalizerBase.java:305)
        at java.base/jdk.internal.icu.text.NormalizerBase.normalize(NormalizerBase.java:457)
        at java.base/jdk.internal.icu.text.NormalizerBase.normalize(NormalizerBase.java:461)
        at java.base/java.text.Normalizer.normalize(Normalizer.java:161)
        at java.base/sun.security.x509.AVA.toRFC2253CanonicalString(AVA.java:915)
        at java.base/sun.security.x509.RDN.toRFC2253StringInternal(RDN.java:435)
        at java.base/sun.security.x509.RDN.toRFC2253String(RDN.java:415)
        at java.base/sun.security.x509.X500Name.getRFC2253CanonicalName(X500Name.java:735)
        at java.base/sun.security.x509.X500Name.hashCode(X500Name.java:399)
        at java.base/javax.security.auth.x500.X500Principal.hashCode(X500Principal.java:479)
        at java.base/java.util.HashMap.hash(HashMap.java:338)
        at java.base/java.util.HashMap.put(HashMap.java:618)
        at okhttp3.internal.tls.BasicTrustRootIndex.<init>(BasicTrustRootIndex.java:37)
        at okhttp3.internal.platform.Platform.buildTrustRootIndex(Platform.java:279)
        at okhttp3.internal.platform.Platform.buildCertificateChainCleaner(Platform.java:173)
        at okhttp3.internal.tls.CertificateChainCleaner.get(CertificateChainCleaner.java:41)
        at okhttp3.OkHttpClient$Builder.sslSocketFactory(OkHttpClient.java:782)
        at gigahorse.support.okhttp.OkhClient.configureSsl(OkhClient.scala:283)
        at gigahorse.support.okhttp.OkhClient.buildClient(OkhClient.scala:233)
        at gigahorse.support.okhttp.OkhClient.buildClient(OkhClient.scala:210)
        at gigahorse.support.okhttp.OkhClient.<init>(OkhClient.scala:36)
        at gigahorse.support.okhttp.Gigahorse.http(Gigahorse.scala:36)
        at sbt.librarymanagement.Http$.http$lzycompute(Http.scala:7)
        at sbt.librarymanagement.Http$.http(Http.scala:7)
        at sbt.internal.librarymanagement.CustomHttp$.http0(CustomHttp.scala:8)
        at sbt.internal.librarymanagement.CustomHttp$.defaultHttpClientBuilder(CustomHttp.scala:11)
        at sbt.internal.librarymanagement.CustomHttp$.defaultHttpClient$lzycompute(CustomHttp.scala:20)
        at sbt.internal.librarymanagement.CustomHttp$.defaultHttpClient(CustomHttp.scala:19)
        at sbt.librarymanagement.ivy.IvyDependencyResolution$.apply(IvyDependencyResolution.scala:33)
        at sbt.internal.Load$.defaultPreGlobal(Load.scala:78)
        at sbt.internal.Load$.$anonfun$defaultLoad$1(Load.scala:50)
        at sbt.internal.Load$.timed(Load.scala:1408)
        at sbt.internal.Load$.defaultLoad(Load.scala:47)
        at sbt.BuiltinCommands$.liftedTree1$1(Main.scala:953)
        at sbt.BuiltinCommands$.doLoadProject(Main.scala:953)
        at sbt.BuiltinCommands$.$anonfun$loadProjectImpl$2(Main.scala:906)
        at sbt.Command$.$anonfun$applyEffect$4(Command.scala:150)
        at sbt.Command$.$anonfun$applyEffect$2(Command.scala:145)
        at sbt.Command$.process(Command.scala:189)
        at sbt.MainLoop$.$anonfun$processCommand$5(MainLoop.scala:245)
        at scala.Option.getOrElse(Option.scala:189)
        at sbt.MainLoop$.process$1(MainLoop.scala:245)
        at sbt.MainLoop$.processCommand(MainLoop.scala:278)
        at sbt.MainLoop$.$anonfun$next$5(MainLoop.scala:163)
        at sbt.State$StateOpsImpl$.runCmd$1(State.scala:289)
        at sbt.State$StateOpsImpl$.process$extension(State.scala:325)
        at sbt.MainLoop$.$anonfun$next$4(MainLoop.scala:163)
        at sbt.internal.util.ErrorHandling$.wideConvert(ErrorHandling.scala:23)
        at sbt.MainLoop$.next(MainLoop.scala:163)
        at sbt.MainLoop$.run(MainLoop.scala:144)
        at sbt.MainLoop$.$anonfun$runWithNewLog$1(MainLoop.scala:119)
        at sbt.io.Using.apply(Using.scala:27)
        at sbt.MainLoop$.runWithNewLog(MainLoop.scala:112)
        at sbt.MainLoop$.runAndClearLast(MainLoop.scala:66)
        at sbt.MainLoop$.runLoggedLoop(MainLoop.scala:51)
        at sbt.MainLoop$.runLogged(MainLoop.scala:42)
        at sbt.StandardMain$.runManaged(Main.scala:215)
        at sbt.xMain$.$anonfun$run$11(Main.scala:133)
        at scala.util.DynamicVariable.withValue(DynamicVariable.scala:62)
        at scala.Console$.withIn(Console.scala:230)
        at sbt.internal.util.Terminal$.withIn(Terminal.scala:569)
        at sbt.internal.util.Terminal$.$anonfun$withStreams$1(Terminal.scala:350)
        at scala.util.DynamicVariable.withValue(DynamicVariable.scala:62)
        at scala.Console$.withOut(Console.scala:167)
        at sbt.internal.util.Terminal$.$anonfun$withOut$2(Terminal.scala:559)
        at scala.util.DynamicVariable.withValue(DynamicVariable.scala:62)
        at scala.Console$.withErr(Console.scala:196)
        at sbt.internal.util.Terminal$.withOut(Terminal.scala:559)
        at sbt.internal.util.Terminal$.withStreams(Terminal.scala:350)
        at sbt.xMain$.withStreams$1(Main.scala:87)
        at sbt.xMain$.run(Main.scala:121)
        at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
        at java.base/java.lang.reflect.Method.invoke(Method.java:580)
        at sbt.internal.XMainConfiguration.run(XMainConfiguration.java:57)
        at sbt.xMain.run(Main.scala:46)
        at xsbt.boot.Launch$.$anonfun$run$1(Launch.scala:149)
        at xsbt.boot.Launch$.withContextLoader(Launch.scala:176)
        at xsbt.boot.Launch$.run(Launch.scala:149)
        at xsbt.boot.Launch$.$anonfun$apply$1(Launch.scala:44)
        at xsbt.boot.Launch$.launch(Launch.scala:159)
        at xsbt.boot.Launch$.apply(Launch.scala:44)
        at xsbt.boot.Launch$.apply(Launch.scala:21)
        at xsbt.boot.Boot$.runImpl(Boot.scala:78)
        at xsbt.boot.Boot$.run(Boot.scala:73)
        at xsbt.boot.Boot$.main(Boot.scala:21)
        at xsbt.boot.Boot.main(Boot.scala)
Caused by: java.lang.NullPointerException: Cannot invoke "java.io.InputStream.available()" because "is" is null
        at java.base/jdk.internal.icu.impl.ICUBinary.getRequiredData(ICUBinary.java:94)
        at java.base/jdk.internal.icu.impl.NormalizerImpl.load(NormalizerImpl.java:431)
        at java.base/jdk.internal.icu.impl.Norm2AllModes$Norm2AllModesSingleton.<init>(Norm2AllModes.java:274)
        at java.base/jdk.internal.icu.impl.Norm2AllModes$NFKCSingleton.<clinit>(Norm2AllModes.java:290)
        at java.base/jdk.internal.icu.impl.Norm2AllModes.getNFKCInstance(Norm2AllModes.java:263)
        at java.base/jdk.internal.icu.text.Normalizer2.getNFKDInstance(Normalizer2.java:124)
        at java.base/jdk.internal.icu.text.NormalizerBase$NFKDModeImpl.<clinit>(NormalizerBase.java:181)
        ... 86 more
[error] java.lang.ExceptionInInitializerError
[error] Use 'last' for the full log.
[warn] Project loading failed: (r)etry, (q)uit, (l)ast, or (i)gnore? (default: r)
```
### Expected behaviour

Sbt works normally

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3-200.fc42.x86_64, Fedora Linux, 42.20250625.0 (Kinoite), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/3zkhny7dn0iq19z4ws7gplx6g8bqjwid-source`

### Notify maintainers

@NeQuissimus @kashw2
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426133
