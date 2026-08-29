From: "hnkNkm" <hnkNkm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] mojo: init at unstable-2026-08-21
Date: Sat, 29 Aug 2026 04:09:45 +0000
Message-ID: <557600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557600
X-GitHub-Login: hnkNkm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Add a source-built `mojo` package (`//KGEN:mojo` via `buildBazelPackage`) after Modular open-sourced the compiler (Apache-2.0 + LLVM exceptions).
- This is not a reopen of the binary-wheel PR #523845. The old package request is #257274.

## Changes

- `pkgs/by-name/mo/mojo/package.nix`
  - Builds the compiler and stdlib with `--config=build-mojo --compilation_mode=opt`.
  - C/C++ toolchain is nixpkgs LLVM 22 and glibc (not Modular's S3 clang / Ubuntu jammy sysroot). `llvm-ifs` is nixpkgs LLVM as well.
  - Host Bazel is nixpkgs `bazel_9`. Host Python is nixpkgs CPython (`local_runtime` plus install_only-style tarballs for `python.toolchain()`).
  - Public `mojo` is a normal `makeWrapper` (no `buildFHSEnv`). `mojo-full` uses the Nix glibc PT_INTERP.
  - `passthru.tests.hello` and `passthru.tests.interpreter` (Nix glibc PT_INTERP, stripped, no `llvm-ifs` runfiles).
  - Follow-on unwrapped derivation strips DWARF, hardlinks duplicate Bazel runfiles, and sets `disallowedReferences` on the fat compile output.
- `pkgs/by-name/mo/mojo/{clang-linux,llvm-ifs-nix,sysroot-nix,python-standalone-nix}.nix`
  - Layout adapters so Modular's Bazel repos resolve against nixpkgs.
- `maintainers/maintainer-list.nix`
  - Add `hnknkm`.

## Testing

Verified on `x86_64-linux` (staging flake using this derivation):

```bash
nix build .#checks.x86_64-linux.hello
nix build .#checks.x86_64-linux.interpreter
```

- `mojo --version` → `Mojo 1.1.0.dev0 (deadbeef)`
- `hello.mojo` prints `Hello, Mojo`
- `mojo-full` PT_INTERP is Nix glibc (`/nix/store/...-glibc-.../lib/ld-linux-x86-64.so.2`), not `/lib64`
- `mojo-full` is stripped; link-time `llvm-ifs` is not in runfiles

- Compile of `//KGEN:mojo` was ~3h38m (11189 actions) on `x86_64-linux`. The public unwrapped output is a follow-on derivation that strips DWARF and hardlinks duplicate Bazel runfiles (about 631 MiB on disk, ~1.0 GiB closure). The compile derivation uses `requiredSystemFeatures = [ "big-parallel" ]`. ofBorg may not finish a full compile.

## Notes

- `x86_64-linux` only. GPU/MAX/CUDA is out of scope.
- Release tag `max/v26.5.0` predates compiler OSS, so this pins post-OSS commit `577b6b839efa11d750cdf264f1094954cc7d5b25` as `unstable-2026-08-21`.
- `meta.sourceProvenance` includes `binaryNativeCode` because the Bazel vendor tarball still contains host tools used during analysis (crashpad, buildifier, Go/Node/uv). The compiler C/C++ toolchain itself is nixpkgs LLVM/glibc; GPU blobs such as nvshmem are not vendored for `//KGEN:mojo`.
- clang 22 needs `ulimit -s unlimited` on the driver wrappers and `-O0` for NativePDB (SIGSEGV at `-O2`).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [x] Package tests at `passthru.tests`.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

Assisted by Cursor Grok 4.6 when drafting the derivation and this summary. I built the package and ran the tests above.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557600
base-commit: be81e5781191e2e8d042d4043f3baad7c2707274
