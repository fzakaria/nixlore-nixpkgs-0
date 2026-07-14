From: "Flinner" <Flinner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openroad: 26Q2 -> 26Q3
Date: Tue, 14 Jul 2026 09:37:37 +0000
Message-ID: <541743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541743
X-GitHub-Login: Flinner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

Bump `openroad` 26Q2 → 26Q3.

Changelog: https://github.com/The-OpenROAD-Project/OpenROAD/compare/26Q2...26Q3

Two patches carried for 26Q2 are now upstream in 26Q3 and are dropped:
- OpenSTA `a5921d1ca` (`std::from_chars` feature-test) — verified present in 26Q3's `OpenSTA/util/StringUtil.cc` (the `#if defined(__cpp_lib_to_chars)` guard).
- OpenROAD `2a9191bc` (`sprintf` → `snprintf`, PR #10127) — verified present in 26Q3's `src/utl/include/utl/Logger.h` (now uses `fmt::format`; no bare `sprintf` remains).

The OpenSTA PinIdLess GCC-15 UB fix (still-open [OpenSTA PR #346](https://github.com/The-OpenROAD-Project/OpenSTA/pull/346)) is **kept** — still needed for the OpenSTA `dcalc` tests to pass under GCC 15.

## ⚠️ Note on CI: unrelated `or-tools` breakage on master

At the time of opening, nixpkgs `master` marks **`or-tools` broken** under the in-progress **Python 3.14** migration (`broken = python3.pythonAtLeast "3.14"`; its `python3.14-pybind11-2.13.6` dependency currently fails a test). Because `openroad` depends on `or-tools`, **ofborg may fail to build `openroad` on master until that transitive breakage is resolved — this is unrelated to this bump.**

To validate the bump itself I built against a nixpkgs rev predating the 3.14 switch (where `or-tools` builds): **OpenROAD 26Q3 builds and its full `make test` suite (8101 tests) passes on x86_64-linux**, and `versionCheckHook` confirms `openroad -version` → `26Q3`. Happy to re-trigger once `or-tools`/`pybind11` are unbroken on master.

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in `nixos/tests` (n/a — no NixOS module)
  - [ ] Package tests at `passthru.tests`
  - [ ] Tests in `lib/tests` or `pkgs/test` (n/a)
- [ ] Ran `nixpkgs-review` on this PR (blocked on master by the `or-tools`/py3.14 breakage above; built against a pre-3.14 rev instead).
- [x] Tested basic functionality of the binary (`./result/bin/openroad -version` → `26Q3`); full `make test` (8101 tests) passes under `doCheck`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. (n/a — routine bump)
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541743
base-commit: 95588bae63d370825fcb82a4eb703e7751edad8e
