From: "TropheusJ" <TropheusJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: temurin-bin-25: jlink does not function - SHA-512 sum check failed
Date: Fri, 21 Aug 2026 04:50:43 +0000
Message-ID: <554925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554925
X-GitHub-Login: TropheusJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When running `temurin-bin-25`'s `jlink`, it always fails with the message `SHA-512 sum check failed!`. `openjdk25` and older temurin binaries do not have this problem.

### Steps to reproduce

run `temurin-bin-25`'s `jlink` with any valid inputs, ex. `jlink --output output --add-modules java.base`

### Expected behaviour

Jlink should create a functional JRE for `temurin-bin-25`, much like it does for the following packages I tested:
- `openjdk25`
- `temurin-bin-17`
- `temurin-bin-21`

### Screenshots

_No response_

### Relevant log output

```console
[tropheusj@geophagus:~]$ jlink --output output --add-modules java.base
Error: SHA-512 sum check failed!
java.lang.AssertionError: SHA-512 sum check failed!
        at jdk.jlink/jdk.tools.jlink.internal.JRTArchive.shaSumMismatch(JRTArchive.java:279)
        at jdk.jlink/jdk.tools.jlink.internal.JRTArchive.lambda$addNonClassResources$0(JRTArchive.java:227)
        at java.base/java.util.stream.ReferencePipeline$3$1.accept(ReferencePipeline.java:214)
        at java.base/java.util.stream.ReferencePipeline$2$1.accept(ReferencePipeline.java:197)
        at java.base/java.util.Spliterators$ArraySpliterator.forEachRemaining(Spliterators.java:1024)
        at java.base/java.util.stream.AbstractPipeline.copyInto(AbstractPipeline.java:570)
        at java.base/java.util.stream.AbstractPipeline.wrapAndCopyInto(AbstractPipeline.java:560)
        at java.base/java.util.stream.AbstractPipeline.evaluate(AbstractPipeline.java:635)
        at java.base/java.util.stream.AbstractPipeline.evaluateToArrayNode(AbstractPipeline.java:291)
        at java.base/java.util.stream.ReferencePipeline.toArray(ReferencePipeline.java:652)
        at java.base/java.util.stream.ReferencePipeline.toArray(ReferencePipeline.java:658)
        at java.base/java.util.stream.ReferencePipeline.toList(ReferencePipeline.java:663)
        at jdk.jlink/jdk.tools.jlink.internal.JRTArchive.addNonClassResources(JRTArchive.java:245)
        at jdk.jlink/jdk.tools.jlink.internal.JRTArchive.collectFiles(JRTArchive.java:164)
        at jdk.jlink/jdk.tools.jlink.internal.JRTArchive.entries(JRTArchive.java:129)
        at jdk.jlink/jdk.tools.jlink.internal.ImageFileCreator.lambda$readAllEntries$0(ImageFileCreator.java:145)
        at java.base/java.lang.Iterable.forEach(Iterable.java:75)
        at jdk.jlink/jdk.tools.jlink.internal.ImageFileCreator.readAllEntries(ImageFileCreator.java:143)
        at jdk.jlink/jdk.tools.jlink.internal.ImageFileCreator.create(ImageFileCreator.java:124)
        at jdk.jlink/jdk.tools.jlink.internal.JlinkTask$ImageHelper.retrieve(JlinkTask.java:1036)
        at jdk.jlink/jdk.tools.jlink.internal.ImagePluginStack.operate(ImagePluginStack.java:194)
        at jdk.jlink/jdk.tools.jlink.internal.JlinkTask.createImage(JlinkTask.java:504)
        at jdk.jlink/jdk.tools.jlink.internal.JlinkTask.run(JlinkTask.java:285)
        at jdk.jlink/jdk.tools.jlink.internal.Main.run(Main.java:50)
        at jdk.jlink/jdk.tools.jlink.internal.Main.main(Main.java:34)
Caused by: java.nio.file.NoSuchFileException: /nix/store/27mv0la6gphqjng9l8bhykkvrx9sbp4h-temurin-bin-25.0.3/man/man1/java.1
        at java.base/sun.nio.fs.UnixException.translateToIOException(UnixException.java:92)
        at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:106)
        at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:111)
        at java.base/sun.nio.fs.UnixFileSystemProvider.newFileChannel(UnixFileSystemProvider.java:213)
        at java.base/sun.nio.fs.UnixFileSystemProvider.newByteChannel(UnixFileSystemProvider.java:244)
        at java.base/java.nio.file.Files.newByteChannel(Files.java:357)
        at java.base/java.nio.file.Files.newByteChannel(Files.java:399)
        at java.base/java.nio.file.spi.FileSystemProvider.newInputStream(FileSystemProvider.java:371)
        at java.base/java.nio.file.Files.newInputStream(Files.java:154)
        at jdk.jlink/jdk.tools.jlink.internal.JRTArchive.shaSumMismatch(JRTArchive.java:269)
        ... 24 more
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11.20260818.0ae2bc1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/wswvrdgsdx3zq9gy1mqnbqnvdh087bbn-source`

### Notify maintainers

@taku0 @FliegendeWurst @Infinidoge @chayleaf @tomodachi94 @msgilligan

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
GitHub: https://github.com/NixOS/nixpkgs/issues/554925
