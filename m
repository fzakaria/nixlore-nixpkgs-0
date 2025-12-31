From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zfp with cuda, a dependency of freecad
Date: Wed, 31 Dec 2025 09:54:31 +0000
Message-ID: <475536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475536
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

use nixos-unstable-small enable global cudaSupport on nixpkgs
```

zfp> [  2%] Building NVCC (Device) object src/CMakeFiles/zfp.dir/cuda_zfp/zfp_generated_cuZFP.cu.o
zfp> nvcc warning : Support for offline compilation for architectures prior to '<compute/sm/lto>_75' will be removed in a future release (Use -Wno-deprecated-gpu-targets to suppress warning).
zfp> In file included from /nix/store/94m6rn64haflwrxb5wqrv4jqdccbhbbi-cuda-merged-12.8/include/cuda_runtime.h:82,
zfp>                  from <command-line>:
zfp> /nix/store/94m6rn64haflwrxb5wqrv4jqdccbhbbi-cuda-merged-12.8/include/crt/host_config.h:143:2: error: #error -- unsupported GNU version! gcc versions later than 14 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
zfp>   143 | #error -- unsupported GNU version! gcc versions later than 14 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
zfp>       |  ^~~~~
zfp> CMake Error at zfp_generated_cuZFP.cu.o.Release.cmake:218 (message):
zfp>   Error generating
zfp>   /build/source/build/src/CMakeFiles/zfp.dir/cuda_zfp/./zfp_generated_cuZFP.cu.o
zfp> 
zfp> 
zfp> make[2]: *** [src/CMakeFiles/zfp.dir/build.make:77: src/CMakeFiles/zfp.dir/cuda_zfp/zfp_generated_cuZFP.cu.o] Error 1
zfp> make[1]: *** [CMakeFiles/Makefile2:1169: src/CMakeFiles/zfp.dir/all] Error 2
zfp> make: *** [Makefile:146: all] Error 2
error: Cannot build '/nix/store/n94p0f98wycp4zs6wbsxr686f213ffbn-zfp-1.0.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/z71c2qs7qnwafyp4ycqn7z06pwmj1rch-zfp-1.0.1
error: Cannot build '/nix/store/wbqngc4lhyigp6000r5d5xpzrswz7dkc-adios2-2.11.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9gpaxfmj7svyxggrz3j6hyl25nfr9a5b-adios2-2.11.0
error: Cannot build '/nix/store/wv8k9cbd7gqsj276libim0pp2db2q8hr-vtk-9.5.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w81jh7dfa34fvbi9q847kcrkk2phmpc2-vtk-9.5.2
error: Cannot build '/nix/store/brx4c7mi94cxg43vs4s60md31i2k8f82-freecad-1.0.2.drv'.
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

hydra search doesn't work for me. 500

### Relevant log output
```console
^
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-cachyos, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

### Notify maintainers

@spease

freecad     @srounce @LordGrimmauld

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475536
