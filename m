From: "bresilla" <bresilla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rerun: add C++ SDK support, build librerun_c from source
Date: Mon, 03 Nov 2025 00:38:53 +0000
Message-ID: <457945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457945
X-GitHub-Login: bresilla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

This PR adds C++ SDK support to the rerun package by building the `librerun_c.a` library from source instead of using prebuilt binaries.

**Changes:**
- Build `rerun_c` Rust package to create `librerun_c.a` 
- Install C++ headers to `dev` output from `rerun_cpp/src/`
- Install CMake configuration files
- Propagate `arrow-cpp` as a build dependency

**Benefits:**
- No GLIBC compatibility issues (library built with system toolchain)
- C++ developers can use Rerun via CMake's `find_package(rerun_sdk)`
- Backwards compatible - existing CLI usage unchanged

**Package structure:**
- `out`: CLI binary + librerun_c.a (176MB)
- `dev`: C++ headers + CMake configs

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- Tested, as applicable:
  - [ ] NixOS tests in `nixos/tests`
  - [x] Package tests at `passthru.tests` (inherited python tests)
  - [ ] Tests in `lib/tests` or `pkgs/test`

- [x] Tested basic functionality of all binary files in `./result/bin`
  `rerun --version` works correctly

- [x] Verified libraries/headers installed
  - `result/lib/librerun_c.a` (176MB, built from source)
  - `result-dev/include/rerun/` contains C++ headers
  - `result-dev/lib/cmake/rerun_sdk/` contains CMake configs

- Nixpkgs Release Notes
  - [x] Not needed (non-breaking enhancement)

- NixOS Release Notes
  - [x] Not applicable (no NixOS module changes)

- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/457945
base-commit: cc41150c615e8796cba11be7eadf34c037ee9a6d
