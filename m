From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.verilogae: 24.0.0mob-unstable-2025-07-21 -> 24.0.0mob-unstable-2026-08-01
Date: Sun, 02 Aug 2026 23:55:51 +0000
Message-ID: <548618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548618
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates verilogae to the latest upstream revision. Upstream moved to pyo3-ffi 0.29, which supports Python 3.14. This fixes the import segfault, so the package is enabled for 3.14 again.

Upstream also removed the default LLVM version and added a `configure` script for LLVM detection. That script is not autotools, so the expression skips it and selects the LLVM feature from `llvmPackages` instead.

Resolves #547634

Note: `python314Packages.dmt-core` still fails. Its dependency `scikit-rf` 1.9.0 fails two of its own tests on Python 3.14. That failure is present on master and is separate from this change (related NGI tracking: ngi-nix/projects#47).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested, as applicable: `pythonImportsCheck` passes for python313Packages.verilogae and python314Packages.verilogae
- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review rev HEAD`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/548618
base-commit: c87d1f28379514724c2cc27ebf5714a39271170e
