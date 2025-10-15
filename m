From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] flang: update support and add flang-rt
Date: Wed, 15 Oct 2025 16:29:09 +0000
Message-ID: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #391942, and should close #516651.

## Summary
Package LLVM Flang as a first-class Fortran compiler in nixpkgs, with runtime library, cc-wrapper integration, and driver compatibility patches backported from upstream.

Based on the excellent initial implementation by @picostove.

## Key Changes

### Packages:

- Update the flang package with standalone build, passthru metadata (langFortran, isFlang, isClang, hardeningUnsupportedFlags)
- Add flang-rt runtime library (libFortranRuntime, libFortranDecimal)

### cc-wrapper integration:

- Recognize -fc1 as frontend invocation (analogous to clang's -cc1)
- Strip -frandom-seed=* when wrapping flang (injected by reproducible-build hook; flang doesn't accept it)
- Use existing hardeningUnsupportedFlags to disable unsupported hardening flags

### Driver patches (backported from upstream):

- warn-on-fbuiltin-and-fno-builtin — accept -fbuiltin/-fno-builtin with warning instead of hard error
- accept-and-ignore-some-gfortran-optimization-flags — handle -fexpensive-optimizations etc.
- use-xflang-in-diagnostics — suggest -Xflang instead of -Xclang in error messages

### MLIR: fix MLIRConfig.cmake for standalone builds

MLIRConfig.cmake unconditionally overwrites `MLIR_TABLEGEN_EXE`, breaking standalone
builds that provide their own pre-built `mlir-tblgen` (e.g. in Nix sandboxed builds).
The patch adds guards to respect caller-set values and auto-creates an imported
`mlir-tblgen` target for downstream consumers. This replaces the previous dummy target
workaround in flang's CMakeLists.txt.

Upstream issue: https://github.com/llvm/llvm-project/issues/150986

### flang-rt: remove unused dependencies

flang-rt does not link against MLIR or libclang; removed unused `CLANG_DIR`/`MLIR_DIR`
cmake flags, build inputs, and the empty `dev` output.

## Tests:

- compile-smoke — basic compilation and response file (@file) support
- driver-flags — wrapper flag filtering, driver diagnostics, and regression coverage for #452306 (comment) issues

## Design
No user-supplied flags are silently dropped. Flag incompatibility is handled at three layers:

1. **cc-wrapper** — flags that should never reach flang are not injected in the first place (hardeningUnsupportedFlags, -frandom-seed filtering)
2. **Upstream patches** — flags commonly passed by Fortran build systems produce warnings, not hard errors
3. **Passthru metadata** — downstream tooling can detect flang and adapt accordingly

## Test plan
- [x] `nix-build -A llvmPackages_21.flang`
- [x] `nix-build -A llvmPackages_21.flang-rt`
- [x] `nix-build -A llvmPackages_21.flang.passthru.tests.compile-smoke`
- [x] `nix-build -A llvmPackages_21.flang.passthru.tests.driver-flags`
- [ ] @VincentVanlaer's reproducer (basic Fortran compilation via mkDerivation)

## Checklist
- [x] I have read the contributing guidelines.
- [x] The PR is formatted using `nix fmt`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/452306
base-commit: 093336a262aa51ada64b1c022681ab46bbb69ecc
