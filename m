From: "snregales" <snregales@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.oxitest: init at 1.0.0
Date: Sun, 28 Jun 2026 20:21:17 +0000
Message-ID: <536432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536432
X-GitHub-Login: snregales
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [oxitest](https://github.com/kalonji-tools/oxitest), a fast Python test runner written in Rust.

oxitest rewrites the slow parts of test infrastructure (collection, scheduling, parallelism, caching, reporting) in Rust while keeping test code in pure Python. It uses PyO3/maturin for the Rust-Python bridge.

- **Homepage**: https://github.com/kalonji-tools/oxitest
- **Documentation**: https://kalonji-tools.github.io/oxitest/
- **License**: MIT
- **PyPI**: https://pypi.org/project/oxitest/

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - [x] `pythonImportsCheck` passes
  - [x] `passthru.tests` (version check + smoke test) verified manually
- [x] Verified evaluation: `nix-instantiate --eval -E '(import ./. {}).python3Packages.oxitest.pname'` → `"oxitest"`
- [x] Added myself to `maintainers/maintainer-list.nix` (first contribution)
- [x] Added to `pkgs/top-level/python-packages.nix`

## Build details

Uses `buildPythonPackage` with `cargoSetupHook` + `maturinBuildHook` + `fetchCargoVendor`, following the same pattern as `pydantic-core`, `polars`, `cryptography`, and `orjson`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/536432
base-commit: ebc9fb0c74d2690a1df0006b4d1cc55a716ab178
