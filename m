From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm: llvm-rc-based windres from LLVM bintools-wrapper preprocesses with the unwrapped clang, missing mingw-w64 headers
Date: Tue, 13 Oct 2026 03:31:08 +0000
Message-ID: <573471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573471
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When cross-compiling to MinGW with an LLVM-based toolchain (e.g. `pkgsCross.ucrtAarch64`, whose default compiler is clang/LLVM), the `${targetPrefix}windres` provided by the bintools wrapper is a symlink to `llvm-rc`:
```bash
# pkgs/development/compilers/llvm/common/bintools.nix
ln -s $llvmBin/llvm-rc $out/bin/${targetPrefix}windres
```
`llvm-rc` in windres mode needs a C preprocessor for `.rc` files. Its lookup logic (`findClang` in `llvm/tools/llvm-rc/llvm-rc.cpp`) is:

1. Resolve its own real path via `getMainExecutable` (which follows symlinks → `<llvm>/bin/llvm-rc`) and look for `<triple>-clang`, `clang-<N>`, `clang`, `clang-cl` in that directory. The unwrapped llvm package’s `bin/` contains no clang, so this fails.
2. Look in `parent_path(argv[0])`. When invoked via `PATH` as a bare name, this is empty and is skipped.
3. Fall back to searching `PATH` for an unprefixed `clang` or `clang-cl` only. It never tries `<triple>-clang` on `PATH`.

In a nixpkgs cross build environment, the unwrapped `clang-<N>/bin` directory is on `PATH` alongside the `<triple>-clang-wrapper/bin` directory. Step 3 therefore finds the unwrapped `clang`, which has none of the `NIX_CFLAGS_COMPILE / -idirafter` include paths for the mingw-w64 headers that the cc-wrapper adds. Any `.rc` file that includes a Windows header fails to preprocess:
```
libcrypto.rc:1:10: fatal error: 'winver.h' file not found
    1 | #include <winver.h>
      |          ^~~~~~~~~~
1 error generated.
llvm-rc: Preprocessing failed.
```
The GCC/binutils-based MinGW toolchains (`pkgsCross.mingwW64`, `pkgsCross.ucrt64`) do not have this problem because nixpkgs patches binutils’ `windres` to locate the prefixed `gcc` next to itself (pkgs/development/tools/misc/binutils/windres-locate-gcc.patch). There is no equivalent handling for `llvm-rc` in the LLVM bintools or the bintools-wrapper.

### Steps to reproduce
```
nix build ".#pkgsCross.ucrtAarch64.openssl_3_6"
```
while openssl_3_6 has the patch from #571534 applied to enable compiling.

 Any package that compiles a `.rc` resource file via `$RC/$WINDRES` with this toolchain should reproduce it. openssl_3_6 was just the package I was working on when I tripped across the issue.

### Expected behaviour

`${targetPrefix}windres` should preprocess `.rc` files with the wrapped cross compiler (`${targetPrefix}clang`), so that the standard mingw-w64 headers resolve, the same way the binutils `windres` does for GCC toolchains.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`
```
### Notify maintainers

@NixOS/llvm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/573471
