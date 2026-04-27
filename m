From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openblas (cross compiled to aarch64 from x86_64)
Date: Mon, 27 Apr 2026 16:30:28 +0000
Message-ID: <514098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514098
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```shell
$ nix build github:NixOS/nixpkgs/28c07e02cb6612f1290146539d60c520bd22593a#pkgsCross.aarch64-multiplatform.openblas
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
/build/source/build/kernel/CMakeFiles/sgemm_kernel_ARMV9SME.S:7:10: fatal error: /build/source/kernel/arm64/sgemm_kernel_sve_v2x4.S: No such file or directory
    7 | #include "/build/source/kernel/arm64/sgemm_kernel_sve_v2x4.S"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[ 17%] Building Fortran object CMakeFiles/LAPACK_OVERRIDES.dir/lapack-netlib/SRC/slaqr5.f.o
make[2]: *** [kernel/CMakeFiles/kernel_ARMV9SME.dir/build.make:2006: kernel/CMakeFiles/kernel_ARMV9SME.dir/CMakeFiles/sgemm_kernel_ARMV9SME.S.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1133: kernel/CMakeFiles/kernel_ARMV9SME.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0, NixOS, 26.05 (Yarara), 26.05.20260418.3866f0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/hyjmz9nnb8spblzrv9g7z8q4c2a7m36l-source`


### Notify maintainers

@ttuegel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514098
