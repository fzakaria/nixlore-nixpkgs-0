From: "secana" <secana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llvmPackages_21.compiler-rt-libc
Date: Sun, 08 Nov 2026 22:37:58 +0000
Message-ID: <585156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585156
X-GitHub-Login: secana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

On aarch64-darwin:

1. `nix build github:NixOS/nixpkgs/31ecbaca1bdefa45dffc409f0250bd8039ea0010#pkgsCross.mingw-ucrt-x86_64-llvm.stdenv.cc`
2. `compiler-rt-libc-x86_64-w64-mingw32-21.1.8` fails while compiling libFuzzer (`lib/fuzzer/FuzzerExtraCountersDarwin.cpp`).

`pkgsCross.mingw-ucrt-aarch64.stdenv.cc` builds, presumably because compiler-rt does not build libFuzzer for aarch64 Windows, so no C++ is compiled there.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
FAILED: [code=1] lib/fuzzer/CMakeFiles/RTfuzzer.x86_64.dir/FuzzerExtraCountersDarwin.cpp.obj
/nix/store/qvvrk2v33651j6vyfv9s4bc3pz06na0d-x86_64-w64-mingw32-clang-wrapper-21.1.8/bin/x86_64-w64-mingw32-clang++ ... -c .../compiler-rt/lib/fuzzer/FuzzerExtraCountersDarwin.cpp
In file included from .../compiler-rt/lib/fuzzer/FuzzerExtraCountersDarwin.cpp:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/cstdint:146:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__config:15:
/nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__configuration/availability.h:290:4: error: "It looks like you're trying to enable vendor availability markup, but you haven't defined the corresponding macros yet!"
.../include/c++/v1/__verbose_abort:23:18: error: unknown type name '_LIBCPP_INTRODUCED_IN_LLVM_15_ATTRIBUTE'
.../include/c++/v1/fstream:711:72: error: out-of-line definition of '__open' does not match any declaration in 'basic_filebuf<_CharT, _Traits>'
...
20 errors generated.
```
### Additional context

The Windows cross compiler includes the headers of the build machine's libc++ (`libcxx-21.1.6+apple-sdk-26.5`).
The cause seems to be `clangWithLibcAndBasicRtAndLibcxx` in `pkgs/development/compilers/llvm/common/default.nix`, which builds `compiler-rt-libc` for `useLLVM` targets:
```nix
clangWithLibcAndBasicRtAndLibcxx = wrapCCWith rec {
  cc = self.clang-unwrapped;
  # This is used to build compiler-rt. Make sure to use the system libc++ on Darwin.
  #
  # FIXME: This should almost certainly use
  # `stdenv.targetPlatform` and `targetPackages.darwin.libcxx`.
  libcxx = if stdenv.hostPlatform.isDarwin then darwin.libcxx else targetLlvmPackages.libcxx;
```
The wrapper comes from `buildLlvmPackages`, so its `hostPlatform` is the build machine. On a Darwin build machine it therefore gets Apple's libc++ even when the target is Windows; I would expect other non-Darwin targets built on Darwin to be affected too, but have not tried. The existing FIXME describes the fix: decide by `stdenv.targetPlatform.isDarwin`.

Workaround: build `compiler-rt-libc` of the cross package set without its C++ parts:
```nix
crossOverlays = [
  (final: prev: {
    llvmPackages_21 = prev.llvmPackages_21.overrideScope (
      _: p: {
        compiler-rt-libc = p.compiler-rt-libc.overrideAttrs (old: {
          cmakeFlags = old.cmakeFlags ++ [
            (lib.cmakeBool "COMPILER_RT_BUILD_LIBFUZZER" false)
            (lib.cmakeBool "COMPILER_RT_BUILD_XRAY" false)
            (lib.cmakeBool "COMPILER_RT_BUILD_MEMPROF" false)
            (lib.cmakeBool "COMPILER_RT_BUILD_ORC" false)
          ];
        });
      }
    );
  })
];
```
With it, the toolchain builds and cross-compiles a Rust binary (`x86_64-pc-windows-gnullvm`, including C code through the `cc` crate) that runs on Windows 11.

Disclosure: I tracked this down and wrote this report with the help of an AI assistant (Claude Code, Claude Opus 5.5). I reproduced the failure, checked the cause in the nixpkgs source and tested the workaround myself.

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 27.2.0, macOS 27.2`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.34.9`
- nixpkgs: `31ecbaca1bdefa45dffc409f0250bd8039ea0010`

### Notify maintainers

@NixOS/llvm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/585156
