From: "rodarima" <rodarima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gfortran: The -isystem flag doesn't look for .mod files, causing "Cannot open module file ...: No such file or directory"
Date: Wed, 15 Jul 2026 10:05:43 +0000
Message-ID: <542181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542181
X-GitHub-Login: rodarima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When adding dependencies to `buildInputs` for C and C++ projects, the headers (.h) are automatically included using the `-isystem` flag. The same method is used for gfortran, but the compiler refuses to look for .mod files unless they are provided by `-I`.

This was reported 18 years ago, but seems to be unfixed on gfortran: <https://gcc.gnu.org/bugzilla/show_bug.cgi?id=35707>

From what I can see, it looks the expected way is to *prepend* `-I` flags instead of using `-isystem`, which takes care of both header files for the preprocessor (`#include`)  and .mod files (use foo).

I encountered this with hdf5-fortran.

### Steps to reproduce
```
% cat flake.nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/release-26.05";
  outputs = { self, nixpkgs }:
  let
    pkgs = import nixpkgs {
      system = "x86_64-linux";
    };
  in {
    devShells.x86_64-linux.default = pkgs.mkShell {
      pname = "devshell";
      buildInputs = with pkgs; [
        hdf5-fortran
        gfortran
      ];
    };
  };
}

% nix develop

$ gfortran --version
GNU Fortran (GCC) 15.2.0
Copyright (C) 2025 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

$ echo $buildInputs
/nix/store/vpc35pg6kfs4pdilkdaavpkcnrcg025d-hdf5-cpp-fortran-1.14.6-dev /nix/store/44y1syyrl8i1anykpgbjbaknjm8adavg-gfortran-wrapper-15.2.0

$ ls /nix/store/vpc35pg6kfs4pdilkdaavpkcnrcg025d-hdf5-cpp-fortran-1.14.6-dev/include/hdf5.mod
/nix/store/vpc35pg6kfs4pdilkdaavpkcnrcg025d-hdf5-cpp-fortran-1.14.6-dev/include/hdf5.mod

$ cat test.f90
program test
  use hdf5
end program test

$ NIX_DEBUG=1 gfortran test.f90
HARDENING: disabled flags: pacret fortify3 shadowstack format strictflexarrays3 libcxxhardeningextensive glibcxxassertions nostrictaliasing fortify trivialautovarinit
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling stackclashprotection
HARDENING: enabling libcxxhardeningfast
HARDENING: enabling zerocallusedregs
HARDENING: enabling strictflexarrays1
HARDENING: enabling stackprotector
HARDENING: enabling strictoverflow
extra flags before to /nix/store/ndpk9n674fw0dmb41qqa64ccgbldyhx4-gfortran-15.2.0/bin/gfortran:
  -fPIC
  -fstack-clash-protection
  -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST
  -fzero-call-used-regs=used-gpr
  -fstrict-flex-arrays=1
  -fstack-protector-strong
  --param
  ssp-buffer-size=4
  -fno-strict-overflow
  -fno-omit-frame-pointer
  -mno-omit-leaf-frame-pointer
  -Wl\,-dynamic-linker=/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ld-linux-x86-64.so.2
original flags to /nix/store/ndpk9n674fw0dmb41qqa64ccgbldyhx4-gfortran-15.2.0/bin/gfortran:
  test.f90
extra flags after to /nix/store/ndpk9n674fw0dmb41qqa64ccgbldyhx4-gfortran-15.2.0/bin/gfortran:
  -B/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/
  -idirafter
  /nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include
  -idirafter
  /nix/store/ndpk9n674fw0dmb41qqa64ccgbldyhx4-gfortran-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include-fixed
  -B/nix/store/wfj219mxvjcdrgdv7dpj7vjqyrd78m1q-gfortran-15.2.0-lib/lib
  -frandom-seed=brq9yc2cld
  -isystem
  /nix/store/vpc35pg6kfs4pdilkdaavpkcnrcg025d-hdf5-cpp-fortran-1.14.6-dev/include
  -isystem
  /nix/store/a9psmsc93llkravrd50rrv8k3dwdw60x-zlib-1.3.2-dev/include
  -isystem
  /nix/store/vpc35pg6kfs4pdilkdaavpkcnrcg025d-hdf5-cpp-fortran-1.14.6-dev/include
  -isystem
  /nix/store/a9psmsc93llkravrd50rrv8k3dwdw60x-zlib-1.3.2-dev/include
  -Wl\,-rpath
  -Wl\,/home/Computational/rarias/jungle/gf/outputs/out/lib
  -L/nix/store/dbz6pb9g67kpgpl95k8d85kzpxm1c32p-zlib-1.3.2/lib
  -L/nix/store/qzj1lnc2vipccl3x4cfqagqa4dzkkfpz-hdf5-cpp-fortran-1.14.6/lib
  -L/nix/store/dbz6pb9g67kpgpl95k8d85kzpxm1c32p-zlib-1.3.2/lib
  -L/nix/store/qzj1lnc2vipccl3x4cfqagqa4dzkkfpz-hdf5-cpp-fortran-1.14.6/lib
  -L/nix/store/dbz6pb9g67kpgpl95k8d85kzpxm1c32p-zlib-1.3.2/lib
  -L/nix/store/qzj1lnc2vipccl3x4cfqagqa4dzkkfpz-hdf5-cpp-fortran-1.14.6/lib
  -L/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib
  -L/nix/store/sq0nrnfwhkc5ljvklnrk5ps4358g4nbj-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0
  -L/nix/store/hngmi01i8wgi25a0byrxcn4ysz5j79mw-gcc-15.2.0-lib/lib
  -L/nix/store/wfj219mxvjcdrgdv7dpj7vjqyrd78m1q-gfortran-15.2.0-lib/lib
test.f90:2:7:

    2 |   use hdf5
      |       1
Fatal Error: Cannot open module file ‘hdf5.mod’ for reading at (1): No such file or directory
compilation terminated.

$ strace -f -e trace=openat gfortran test.f90 |& grep 'hdf5\.mod'
[pid 1870114] openat(AT_FDCWD, "hdf5.mod", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 1870114] openat(AT_FDCWD, "./hdf5.mod", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 1870114] openat(AT_FDCWD, "/nix/store/ndpk9n674fw0dmb41qqa64ccgbldyhx4-gfortran-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/finclude/hdf5.mod", O_RDONLY) = -1 ENOENT (No such file or directory)
Fatal Error: Cannot open module file ‘hdf5.mod’ for reading at (1): No such file or directory
```
### Expected behaviour

Adding dependencies with .mod files to buildInputs should make them available to gfortran invocations without manually adding the -I flags.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

-

### Notify maintainers

@vcunat @Ericson2314 @balsoft @andir @leona-ya @pyrox0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542181
