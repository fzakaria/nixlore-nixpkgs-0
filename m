From: "AkosSeres" <AkosSeres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-cli: broken on aarch64-linux, packaged libsignal-client JAR lacks libsignal_jni_aarch64.so
Date: Wed, 08 Apr 2026 21:37:50 +0000
Message-ID: <508076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508076
X-GitHub-Login: AkosSeres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`signal-cli` is broken on Linux aarch64 in nixpkgs. The packaged upstream libsignal-client JAR does not contain the required native library `libsignal_jni_aarch64.so`, so `signal-cli` fails at startup with a missing native library error and cannot run.

### Steps to reproduce

1. Execute `signal-cli receive` on aarch64-linux

### Expected behaviour

I would expect it to work without library dependency errors

### Screenshots

_No response_

### Relevant log output

```console
$ signal-cli receive
WARNING: A restricted method in java.lang.System has been called
WARNING: java.lang.System::loadLibrary has been called by org.signal.libsignal.internal.Native in an unnamed module (file:/nix/store/amsj3kpimznvv4hjkj6zr0f0kqz7giya-signal-cli-0.14.1/lib/libsignal-client-0.87.4.jar)
WARNING: Use --enable-native-access=ALL-UNNAMED to avoid a warning for callers in this module
WARNING: Restricted methods will be blocked in a future release unless native access is enabled

WARN  Manager - Failed to call libsignal-client: no signal_jni in java.library.path: /nix/store/h78icsfxi0bzl509pa803vnq4syxl8pd-libmatthew-java-0.8/lib/jni:/nix/store/16jwyaaa0xc65n2i5vnpj7w3n444rml4-dbus-java-2.7/share/java/dbus:/nix/store/amsj3kpimznvv4hjkj6zr0f0kqz7giya-signal-cli-0.14.1/lib
Missing required native library dependency: libsignal-client
```

### Additional context

`/nix/store/amsj3kpimznvv4hjkj6zr0f0kqz7giya-signal-cli-0.14.1/lib/libsignal-client-0.87.4.jar` only contains the following dynamic libraries:

```
 22518144  1980-02-01 00:00   libsignal_jni_aarch64.dylib
 23804352  1980-02-01 00:00   libsignal_jni_amd64.dylib
149770128  1980-02-01 00:00   libsignal_jni_amd64.so
 19340288  1980-02-01 00:00   signal_jni_amd64.dll
```

This shows that the package can only support: aarch64-darwin, aarch64-linux, x86_64-linux

For further platform support, it would need to be compiled from source.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.34, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`

### Notify maintainers

@notklea 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/508076
