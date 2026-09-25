From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: petsc (rocm)
Date: Fri, 25 Sep 2026 16:07:26 +0000
Message-ID: <566900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566900
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-build . --no-out-link -A pkgs.pkgsRocm.petsc`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/344289607

### Relevant log output
```console
petsc> installcheck flags: -j32 SHELL=/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash -f makefile PETSC_DIR=/nix/store/lpcxls74b8q1ar4na9w26z0znmzhsc7z-petsc-3.21.4 PETSC_ARCH= check_install
petsc> Running PETSc check examples to verify correct installation
petsc> Using PETSC_DIR=/nix/store/lpcxls74b8q1ar4na9w26z0znmzhsc7z-petsc-3.21.4 and PETSC_ARCH=
petsc> Possible error running C/C++ src/snes/tutorials/ex19 with 1 MPI process
petsc> See https://petsc.org/release/faq/
petsc> [localhost:24396] No HIP capabale device found. Disabling component.
petsc> lid velocity = 0.0016, prandtl # = 1., grashof # = 1.
petsc> Number of SNES iterations = 2
petsc> Possible error running C/C++ src/snes/tutorials/ex19 with 2 MPI processes
petsc> See https://petsc.org/release/faq/
petsc> [localhost:24421] No HIP capabale device found. Disabling component.
petsc> [localhost:24422] No HIP capabale device found. Disabling component.
petsc> lid velocity = 0.0016, prandtl # = 1., grashof # = 1.
petsc> Number of SNES iterations = 2
petsc> 0a1,2
petsc> > [localhost:24452] No HIP capabale device found. Disabling component.
petsc> > [localhost:24451] No HIP capabale device found. Disabling component.
petsc> 3,4c5,6
petsc> <   1 SNES Function norm 4.12227e-06
petsc> <   2 SNES Function norm 6.098e-11
petsc> ---
petsc> >   1 SNES Function norm 3.32882e-06
petsc> >   2 SNES Function norm < 1.e-11
petsc> /build/source/src/snes/tutorials
petsc> Possible problem with ex19 running with HYPRE, diffs above
petsc> =========================================
petsc> 0a1,2
petsc> > [localhost:24481] No HIP capabale device found. Disabling component.
petsc> > [localhost:24482] No HIP capabale device found. Disabling component.
petsc> /build/source/src/snes/tutorials
petsc> Possible problem with ex19 running with MUMPS, diffs above
petsc> =========================================
petsc> 0a1
petsc> > [localhost:24507] No HIP capabale device found. Disabling component.
petsc> /build/source/src/snes/tutorials
petsc> Possible problem with ex19 running with SuiteSparse, diffs above
petsc> =========================================
petsc> 0a1
petsc> > [localhost:24531] No HIP capabale device found. Disabling component.
petsc> /build/source/src/snes/tutorials
petsc> Possible problem with ex19 running with SuperLU_DIST, diffs above
petsc> =========================================
petsc> 0a1
petsc> > [localhost:24688] No HIP capabale device found. Disabling component.
petsc> /build/source/src/vec/vec/tests
petsc> Possible problem with ex47 running with HDF5, diffs above
petsc> =========================================
petsc> Possible error running Fortran example src/snes/tutorials/ex5f with 1 MPI process
petsc> See https://petsc.org/release/faq/
petsc> [localhost:24837] No HIP capabale device found. Disabling component.
petsc> Number of SNES iterations =     3
petsc> Completed PETSc check examples
petsc> Error while running make check
petsc> make: *** [makefile:131: check] Error 1
```
### Additional context

It's an `openmpi` change that introduces the failure https://github.com/NixOS/nixpkgs/pull/558804. Found via bisect based on this hydra failure: https://hydra.nixos.org/build/344289607. The `.pkgsRocm.` version of `petsc` was built successfully on hydra prior to the `openmpi` change to support rocm.

`openmpi` is version `5.0.11` on `staging`. Changing to that version does not resolve the build failure.

### System metadata

λ › nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.45, NixOS, 26.11 (Zokor), 26.11.git.1a47732a5488`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/6xj2vv19x702f7fvmyjizckwlw6i1fdd-nixos/nixos`

### Notify maintainers

@qbisi as `petsc` maintainer
@markuskowa for reference.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/566900
