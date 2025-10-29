From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.bitsandbytes
Date: Wed, 29 Oct 2025 12:21:50 +0000
Message-ID: <456713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456713
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```bash
git ls-remote https://github.com/NixOS/nixpkgs nixos-unstable-small
```
Nixpkgs version as of writing: 7f2539ca08e04c9bd337c00a80fefec5bd146b29
```bash
nix-build --pure \
https://github.com/NixOS/nixpkgs/archive/7f2539ca08e04c9bd337c00a80fefec5bd146b29.tar.gz \
--arg config '{ allowUnfree = true; cudaSupport = true; }' \
--attr python313Packages.bitsandbytes
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos-cuda.org/build/2266/nixlog/92

### Relevant log output
```console
In file included from /build/source/csrc/pythonInterface.cpp:8:
/build/source/csrc/ops.cuh:14:10: fatal error: cublasLt.h: No such file or directory
   14 | #include <cublasLt.h>
      |          ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/bitsandbytes.dir/build.make:107: CMakeFiles/bitsandbytes.dir/csrc/pythonInterface.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/csrc/kernels.cuh:7,
                 from /build/source/csrc/kernels.cu:7:
/build/source/csrc/ops.cuh:14:10: fatal error: cublasLt.h: No such file or directory
   14 | #include <cublasLt.h>
      |          ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/bitsandbytes.dir/build.make:137: CMakeFiles/bitsandbytes.dir/csrc/kernels.cu.o] Error 1
In file included from /build/source/csrc/kernels.cuh:7,
                 from /build/source/csrc/ops.cu:10:
/build/source/csrc/ops.cuh:14:10: fatal error: cublasLt.h: No such file or directory
   14 | #include <cublasLt.h>
      |          ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/bitsandbytes.dir/build.make:122: CMakeFiles/bitsandbytes.dir/csrc/ops.cu.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/bitsandbytes.dir/all] Error 2
make: *** [Makefile:91: all] Error 2
```
### Additional context
```console
$ git ls-remote https://github.com/NixOS/nixpkgs nixos-unstable
6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce	refs/heads/nixos-unstable

$ nix-build --pure https://github.com/NixOS/nixpkgs/archive/6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce.tar.gz --arg config '{ allowUnfree = true; cudaSupport = true; }' --attr python313Packages.bitsandbytes
/nix/store/lca4ks12vnfi9dk26zj3mpgzxg4jxw8g-python3.13-bitsandbytes-0.48.1
```
My `bisect-test.sh`:
```bash
#!/usr/bin/env bash
set -e

COMMIT=$(git rev-parse HEAD)
echo "Testing commit: $COMMIT"

# Any failure is marked as bad
if nix-build --pure . \
    --arg config '{ allowUnfree = true; cudaSupport = true; }' \
    --attr python313Packages.bitsandbytes
then
    echo "✓ Build succeeded at $COMMIT"
    exit 0
else
    echo "✗ Build failed at $COMMIT"
    exit 1
fi
```
```console
# Start bisect
git bisect start 7f2539ca08e04c9bd337c00a80fefec5bd146b29 6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce

# Run automated bisect
git bisect run ./bisect-test.sh

# Exit when done
git bisect reset

# I'll share my results in the comments
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.1`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`

### Notify maintainers

@bcdarwin @06kellyjac

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456713
