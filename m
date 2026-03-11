From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xgcc-15.2.0 on riscv64-linux - bootstrap assembler rejects zca/zcd ISA extensions
Date: Wed, 11 Mar 2026 00:59:06 +0000
Message-ID: <498689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498689
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. On an x86_64-linux host with `boot.binfmt.emulatedSystems = [ "riscv64-linux" ]`, attempt any native riscv64-linux build that requires rebuilding gcc from source:

```
nix build --system riscv64-linux nixpkgs#hello
```

2. The build gets through the GCC compilation itself but fails at `configure-target-libgcc` when the freshly built xgcc tries to compile a test program and the bootstrap assembler rejects the output.

The failing derivation is `/nix/store/cm2cg1sdbsfng3h67n8gipxb8q39609x-xgcc-15.2.0.drv`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Assembler messages:
Error: rv64imafdc_zicsr_zifencei_zmmul_zca_zcd: unknown prefixed ISA extension `zca'
/nix/var/nix/builds/nix-1653543-2415853099/ccicpQaf.s:3: Error: rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zifencei2p0_zmmul1p0_zca1p0_zcd1p0: unknown prefixed ISA extension `zca'
configure:3818: $? = 1
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "GNU C Runtime Library"
| #define PACKAGE_TARNAME "libgcc"
| #define PACKAGE_VERSION "1.0"
| #define PACKAGE_STRING "GNU C Runtime Library 1.0"
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL "http://www.gnu.org/software/libgcc/"
| /* end confdefs.h.  */
|
| int
| main ()
| {
|
|   ;
|   return 0;
| }
configure:3832: error: in `/nix/var/nix/builds/nix-1653543-2415853099/build/riscv64-unknown-linux-gnu/libgcc':
configure:3834: error: cannot compute suffix of object files: cannot compile
See `config.log' for more details
make[1]: *** [Makefile:13220: configure-target-libgcc] Error 1
```

### Additional context

GCC 15 now implies `zca` from the `C` extension by default ([gcc-patches: "c implies zca, and conditionally zcf & zcd"](https://gcc.gnu.org/pipermail/gcc-patches/2024-July/656438.html)). The newly built xgcc emits assembly with `zca`/`zcd` in the `.attribute arch` directive, but the assembler bundled in the riscv64-linux bootstrap tarball (binutils from the GCC 13.2.0 era) doesn't support Zc\* extensions. Binutils added Zca/Zcd support in [July 2023](https://sourceware.org/pipermail/binutils-cvs/2023-July/062403.html), but the bootstrap tarball predates that.

The fix is to regenerate the riscv64-linux bootstrap tarballs with a newer binutils. This is the same class of problem as #275848 (fixed in Jan 2024 by updating the tarballs). PR #494106 would also resolve this as part of its bootstrap overhaul.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.17.0-1008-azure, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Determinate Nix 3.16.3) 2.33.3`
- nixpkgs: `/nix/store/nbylyyw8k98a0an6p6nz0hvk5psygwb8-source`

### Notify maintainers

@fgaz @NixOS/stdenv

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498689
