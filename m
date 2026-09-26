From: "Wizermil" <Wizermil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gfortran: darwin binaries keep the whole compiler as a runtime dependency
Date: Sat, 26 Sep 2026 13:44:15 +0000
Message-ID: <567165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567165
X-GitHub-Login: Wizermil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11), `26.11.20260926.d54020a`

### Describe the bug

On aarch64-darwin, packages built with gfortran keep `gfortran-15.3.0` in their runtime closure. That is the compiler output, not `gfortran-15.3.0-lib`. I found it as a direct reference of openblas, lapack-reference, arpack, hdf5-fortran, R and python3Packages.scipy. For `openblas`, that one reference accounts for 1.5 GiB of a 1.6 GiB closure: the compiler itself, llvm, clang and apple-sdk.

The cached x86_64-linux openblas is 92 MiB. The RUNPATH of its `libopenblas.so.0.3` only lists glibc, `gcc-15.3.0-lib` and `gfortran-15.3.0-lib`.

For openblas, scipy and a hello-world program, the reference comes from two `LC_RPATH` entries that the GCC driver adds on darwin:

- `gfortran-15.3.0/lib`
- `gfortran-15.3.0/lib/gcc/arm64-apple-darwin/15.3.0`

Neither directory contains a dylib. The runtime libraries are in `gfortran-15.3.0-lib`, and binaries load them by absolute install name. So these rpaths are never used, but Nix still counts the store path as a reference.

The driver's link spec has `%{!nodefaultrpaths:%(darwin_rpaths)}`. Judging by `gfortran -###`, that adds `-rpath @loader_path` plus one `-rpath` per library directory. Linux stdenv runs `patchelf --shrink-rpath` on every output during fixup (the patchelf setup hook), and I couldn't find an equivalent step in the darwin stdenv.

### Steps to reproduce

```sh
echo 'print *, "hi"; end' > hello.f90
nix shell nixpkgs#gfortran -c gfortran hello.f90 -o hello
otool -l hello | grep -A2 LC_RPATH | grep gfortran-15.3.0/
#   path /nix/store/…-gfortran-15.3.0/lib/gcc/arm64-apple-darwin/15.3.0
#   path /nix/store/…-gfortran-15.3.0/lib
otool -L hello   # libgfortran and libquadmath come from gfortran-15.3.0-lib

nix why-depends nixpkgs#openblas nixpkgs#gfortran.cc.out
#   openblas-0.3.33 └── gfortran-15.3.0
```

Scipy has the same two rpaths in `scipy/linalg/_fblas` and `scipy/odr/__odrpack`.

### Expected behaviour

Outputs built with gfortran should only depend on `gfortran-15.3.0-lib`, as on Linux.

Building `hello` with `-nodefaultrpaths` gives a binary with no `LC_RPATH` at all, and it still runs. I haven't checked what else might rely on the default rpaths. I also don't know which fix fits best: passing `-nodefaultrpaths` from the darwin wrapper, or a darwin fixup that drops rpaths pointing at directories without dylibs.

### Additional context

I found this while trimming the closure of a Python environment with scipy. These are related but different darwin rpath problems: #436881 and #398156 are about duplicate `LC_RPATH` entries for `gfortran-lib`, not unused ones.

Disclosure: an AI assistant (Claude) helped investigate and draft this report. I reran the commands above myself before posting.

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 27.0.0, macOS 27.0`
- multi-user?: `yes`
- version: `nix-env (Nix) 2.34.8`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@vcunat @Ericson2314 @balsoft @andir @pyrox0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I assert that I have read the automation/AI policy and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567165
