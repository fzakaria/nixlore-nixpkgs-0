From: "sachin-sankar" <sachin-sankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] arrow-cpp, pyarrow: 24.0.0 -> 26.0.1
Date: Mon, 23 Nov 2026 08:22:10 +0000
Message-ID: <592017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592017
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# PR report — arrow-cpp / pyarrow: 24.0.0 → 26.0.1

- `pkgs/by-name/ar/arrow-cpp/package.nix` (carries the version; pyarrow inherits it)
- `pkgs/development/python-modules/pyarrow/default.nix` (user-facing `pyarrow` package)

---

## Summary

Updates Apache Arrow (C++ library) and PyArrow (Python bindings) from 24.0.0 to
26.0.1 (latest upstream release, 2026-11-03). PyArrow has no version of its own
in the nixpkgs file — it does `inherit (arrow-cpp) version src;` — so the bump
lands in `arrow-cpp`, with `pyarrow` adjusted for the 26-generation build
backend changes.

## Changes

### arrow-cpp (`package.nix`)

| Area | Change | Why |
|---|---|---|
| `version` | `24.0.0` → `26.0.1` | new upstream release |
| `src` hash | `sha256-qTdkz…` → `sha256-Z/r6L…` | new source |
| `patches` / `patchFlags` / `fetchpatch` arg | **removed** | the azurite flaky-test fix (apache/arrow#50878, commit `e6a89be`) is already upstream in 26.0.1 |
| mimalloc pin | `v3.1.5` → `v3.4.1` | matches 26.0.1 `cpp/thirdparty/versions.txt` |
| xsimd pin | `14.0.0` → `14.2.0` | matches 26.0.1 `cpp/thirdparty/versions.txt` |
| `buildInputs` | **added `simdjson`** | new hard requirement in 26: `ARROW_WITH_SIMDJSON` is forced on when `ARROW_PARQUET` or `ARROW_JSON` is set (both are on here); CMake `find_package(simdjson)` fails without it. nixpkgs simdjson 5.0.5 ≥ required 4.3.0 |
| `buildInputs` | **added `uriparser`** | new hard requirement in 26: "uriparser is mandatory: `arrow::util::Uri` is part of core Arrow" (required ≥ 0.9.6; nixpkgs ships 1.0.3, provides both CMake config and `liburiparser.pc`) |
| `arrow-testing` rev | `19dda67f…` → `5a26d357…` | aligns with the `testing` submodule pointer at tag `apache-arrow-26.0.1` |
| `parquet-testing` rev | `a3d96a65…` → `56653c43…` | aligns with the `cpp/submodules/parquet-testing` pointer at tag `apache-arrow-26.0.1`; the old rev predates `flba12_timestamp.parquet` (added 2026-09-15), which 3 parquet reader tests in 26 need — with the old pin, `parquet-reader-test`, `parquet-arrow-reader-writer-test`, `parquet-arrow-metadata-test` failed in ctest |

Unchanged (still valid for 26): jemalloc 5.3.0, substrait v0.44.0, all feature
flags, CMake flag list, GTest filters, disabled installCheck tests.

### pyarrow (`default.nix`)

| Area | Change | Why |
|---|---|---|
| `version` / `src` | automatically `26.0.1` via `inherit (arrow-cpp)` | no edit needed |
| `pytest-lazy-fixture` | removed (arg + `nativeCheckInputs`) | 26's test suite no longer uses `lazy_fixture` anywhere under `python/` |
| `PYARROW_BUNDLE_ARROW_CPP_HEADERS` env | **removed** | knob no longer exists in 26; the CMake option is now `PYARROW_BUNDLE_ARROW_CPP` (default OFF) |
| `PYARROW_CMAKE_OPTIONS` | replaced by `CMAKE_ARGS = "-DPYARROW_BUNDLE_ARROW_CPP=OFF -DCMAKE_INSTALL_RPATH=${arrow-cpp}/lib"` | since the scikit-build-core migration (24.0.0), legacy `PYARROW_*` env vars are no longer read; extra CMake args go through `CMAKE_ARGS` (scikit-build-core config setting `cmake.args`) |

Test lists (`disabledTestPaths`, `disabledTests = [ "GcsFileSystem" ]`) and
`pythonImportsCheck` verified unchanged against the 26.0.1 tree — all referenced
test files/ids still exist.

> Hash note for reviewers: current nixpkgs `fetchFromGitHub` fetcher verifies
> recursive (NAR) hashes of the unpacked source tree, so all `fetchFromGitHub`
> hashes in this PR were computed with `nix hash path --type sha256 --sri <unpacked-dir>`.

## Tests conducted

All on `x86_64-linux`, Python 3.14 (nixpkgs master `python314` = 3.14.10),
numpy 2.5.4, pandas 3.0.4.

### 1. Full package build (nixpkgs master rev pinned, no repo clone)

- `arrow-cpp 26.0.1` — build **OK**
- `python3.14-pyarrow 26.0.1` — build **OK**
- Store paths:
  - `/nix/store/z3b2jsjqlmbhr7p4kb0npjrxl0qa19gw-arrow-cpp-26.0.1`
  - `/nix/store/22vjhs70qhs6mfb5p0gd8xw69yj2j7sv-python3.14-pyarrow-26.0.1`

### 2. Upstream C++ test suite (arrow-cpp `installCheckPhase`, ctest)

- **102/102 tests passed (100%)** — includes the full `unittest` label set
  (compute, dataset, acero, flight, flight-sql, substrait, filesystem,
  parquet, azure/azurite, …).
- Note: with the *old* parquet-testing pin, 3 parquet reader tests failed;
  after aligning the test-data revs to the 26.0.1 submodule pointers, the
  suite is fully green.

### 3. PyArrow pytest suite (package `doCheck` phase)

- **8053 passed, 377 skipped, 94 deselected (per package `disabledTestPaths`),
  24 xfailed, 1 xpassed — 0 failures.**

### 4. Common-usage smoke suite (11 tests, all passed)

Run against the built module tree composed into an interpreter with
`python314.withPackages [pandas numpy <updated pyarrow>]`:

| # | Test | Result |
|---|---|---|
| 1 | version + core types (`pa.__version__ == "26.0.1"`) | PASS |
| 2 | arrays + compute (`sum` / `max` / `filter`) | PASS |
| 3 | table ops (filter / sort / concat) | PASS |
| 4 | IPC round trip (file + memory stream) | PASS |
| 5 | Feather v2 write/read | PASS |
| 6 | Parquet round trip: snappy + AES-GCM encrypted (`FileEncryptionProperties`, confirms `PARQUET_ENCRYPTION` build flag) | PASS |
| 7 | CSV write/read + JSON read | PASS |
| 8 | ORC round trip | PASS |
| 9 | Dataset API over multi-file Parquet dir | PASS |
| 10 | RecordBatch / iterators / scalars | PASS |
| 11 | pandas interop (`to_pandas` → `pa.table` round trip) | PASS |

**Total: 11/11 passed.**

## Things done
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592017
base-commit: a49b7be705746285c536b11ef6499f4dc801ac53
