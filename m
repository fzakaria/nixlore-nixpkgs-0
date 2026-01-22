From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] patch-shebangs: optimize bash and add ANSI C implementation
Date: Thu, 22 Jan 2026 15:23:46 +0000
Message-ID: <482713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482713
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

The `patchShebangs` hook is called during the fixup phase of nearly every package build. For most packages this is fast, but **large projects with thousands of scripts become a serious bottleneck**:

- **Electron**: 5000+ scripts to patch
- **Chromium**: 3000+ scripts  
- **Node.js monorepos**: Often 2000+ scripts in node_modules
- **Qt/KDE applications**: 1000+ scripts

With the original bash implementation, patching 1000 files takes **26 seconds**. For Electron builds, this means **2+ minutes** spent just on shebang patching, which adds up significantly in CI pipelines and when iterating on package development.

## Benchmark Results

| Files | Original Bash | Optimized Bash | C Implementation |
|-------|---------------|----------------|------------------|
| 1000  | 26.1s         | 16.5s          | 0.12s            |

**C implementation is 217x faster than original bash** (0.12s vs 26.1s for 1000 files).

For Electron-scale builds (5000+ files), this reduces shebang patching from **~2.5 minutes to ~0.6 seconds**.

## Implementation

The C implementation:
- Is added as a package (`patchShebangs`) in `extraNativeBuildInputs` of final stdenv
- The shell hook auto-detects the binary and dispatches to it when available
- Falls back to bash implementation during bootstrap stages (before C compiler is available)
- Handles all edge cases identically to bash: `env` shebangs, `-S` flag, read-only files, timestamp preservation, recursive directories
- Compiles with standard C flags for maximum portability
- Includes comprehensive test suite (`patchShebangs.passthru.tests`)

## Changes

### Commit 1: Bash optimizations
- Reuse temp file across all files (avoids `mktemp` per-file overhead)
- Use `touch -r` instead of `stat` + `touch --date` (avoids subshell)
- Use `printf`/`tail` instead of `sed` for shebang replacement

### Commit 2: C implementation + integration
- Portable C implementation with identical CLI interface
- Package definition at `pkgs/build-support/setup-hooks/patch-shebangs/`
- Shell hook dispatches to C binary when available
- Added to final stdenv's `extraNativeBuildInputs`
- Test suite with 14 test cases covering all functionality

---

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482713
base-commit: 7ae292f8fb00e304607bc207c45f1c74f4463ec5
