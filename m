From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: llvm.dev
Date: Mon, 27 Oct 2025 16:49:26 +0000
Message-ID: <456247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456247
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

544961dfcce8

### Introduction

Building **llvm.dev** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A llvm.dev && nix-build '<nixpkgs>' -A llvm.dev --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#llvm.dev && nix build nixpkgs#llvm.dev --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A llvm.dev)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#llvm.dev)
```
### Diffoscope log
```console
--- /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev
+++ /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev.check
│   --- /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/lib
├── +++ /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev.check/lib
│ │   --- /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/lib/cmake
│ ├── +++ /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev.check/lib/cmake
│ │ │   --- /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/lib/cmake/llvm
│ │ ├── +++ /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev.check/lib/cmake/llvm
│ │ │ │   --- /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/lib/cmake/llvm/LLVMConfig.cmake
│ │ │ ├── +++ /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev.check/lib/cmake/llvm/LLVMConfig.cmake
│ │ │ │ @@ -347,15 +347,15 @@
│ │ │ │  set(LLVM_CMAKE_DIR "/nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/lib/cmake/llvm")
│ │ │ │  set(LLVM_TOOLS_BINARY_DIR "/nix/store/zdviabsscrxyh1wxwkgzgpzgqy5yblk5-llvm-21.1.1/bin")
│ │ │ │  set(LLVM_HAVE_OPT_VIEWER_MODULES 0)
│ │ │ │  set(LLVM_CONFIGURATION_TYPES )
│ │ │ │  set(LLVM_ENABLE_SHARED_LIBS OFF)
│ │ │ │  
│ │ │ │  set(LLVM_DEFAULT_EXTERNAL_LIT "/nix/store/zdviabsscrxyh1wxwkgzgpzgqy5yblk5-llvm-21.1.1/bin/llvm-lit")
│ │ │ │ +set(LLVM_LIT_ARGS "--verbose -j16")
│ │ │ │ -set(LLVM_LIT_ARGS "--verbose -j24")
│ │ │ │  
│ │ │ │  if(NOT TARGET LLVMSupport)
│ │ │ │    include("${LLVM_CMAKE_DIR}/LLVMExports.cmake")
│ │ │ │    
│ │ │ │  endif()
│ │ │ │  
│ │ │ │  # By creating the following targets here, subprojects that depend on
```
### Notify maintainers

@NixOS/llvm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456247
