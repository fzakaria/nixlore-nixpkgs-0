From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: opencv
Date: Tue, 04 Nov 2025 08:22:42 +0000
Message-ID: <458381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458381
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

2fb006b87f04

### Introduction

Building **opencv** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A opencv && nix-build '<nixpkgs>' -A opencv --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#opencv && nix build nixpkgs#opencv --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A opencv)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#opencv)
```
### Diffoscope log
```console
--- /nix/store/gipgq73dmxxqmhjh4s803m1h78j2rgq5-opencv-4.12.0
+++ /nix/store/gipgq73dmxxqmhjh4s803m1h78j2rgq5-opencv-4.12.0.check
│   --- /nix/store/gipgq73dmxxqmhjh4s803m1h78j2rgq5-opencv-4.12.0/lib
├── +++ /nix/store/gipgq73dmxxqmhjh4s803m1h78j2rgq5-opencv-4.12.0.check/lib
│ │   --- /nix/store/gipgq73dmxxqmhjh4s803m1h78j2rgq5-opencv-4.12.0/lib/libopencv_core.so.4.12.0
│ ├── +++ /nix/store/gipgq73dmxxqmhjh4s803m1h78j2rgq5-opencv-4.12.0.check/lib/libopencv_core.so.4.12.
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -7191,15 +7191,15 @@
│ │ │  General configuration for OpenCV 4.12.0 =====================================
│ │ │    Version control:               unknown
│ │ │    Extra modules:
│ │ │      Location (extra):            /build/source/opencv_contrib
│ │ │      Version control (extra):     unknown
│ │ │    Platform:
│ │ │      Timestamp:                   1980-01-01T00:00:00Z
│ │ │ +    Host:                        Linux 6.17.3 x86_64
│ │ │ -    Host:                        Linux 6.12.47 x86_64
│ │ │      CMake:                       4.1.2
│ │ │      CMake generator:             Unix Makefiles
│ │ │      CMake build tool:            /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gnumake-4.4.1/bin
/make
│ │ │      Configuration:               Release
│ │ │      Algorithm Hint:              ALGO_HINT_ACCURATE
│ │ │    CPU/HW features:
│ │ │      Baseline:                    SSE SSE2 SSE3
```
### Notify maintainers

@basvandijk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458381
