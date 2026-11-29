From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-studio: Running Android tests fail with libz.so.1 not found when using IDE-managed JDKs
Date: Sun, 29 Nov 2026 23:59:59 +0000
Message-ID: <595303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595303
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Running on-device Android tests fail with this error:
```
/home/ulysses/.jdks/openjdk-21.0.2/bin/java: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
```
The problem was not present in NixOS 26.05 (because the old Android Studio version does not support latest Android Gradle Plugin). Usual Gradle tasks are not affected by this bug.

### Steps to reproduce

Run on-device Android tests in Android Studio.

### Minimal reproducer
```nix

```
### Expected behaviour

Tests run without JDK related errors.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

The suspected culprit is this recent [commit](https://android.googlesource.com/platform/tools/base/+/bb677ddc02c3b53c419bfa86933f6882d3efaa95) in Android Gradle Plugin that makes Gradle spawn workers with clean environments, making the `LD_LIBRARY_PATH` environment variable set in the NixOS-specific wrapper not effective for the workers.

The current workaround is to patch the IDE-managed JDK:
```shell
JDK="$HOME/.jdks/openjdk-21.0.2" # replace with your IDE-managed JDK
ZLIB="$(nix-build '<nixpkgs>' -A zlib --no-out-link)/lib"
patchelf --add-rpath "$ZLIB" "$JDK/bin/java"
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.119, NixOS, 26.05 (Yarara), 26.05.20261127.2ced669`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/z9ziznngssx0al11wsfypp4njfar36kh-source`

### Notify maintainers

@alapshin @RossComputerGuy @numinit @johnrtitor @adrian-gierakowski @hadilq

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
GitHub: https://github.com/NixOS/nixpkgs/issues/595303
