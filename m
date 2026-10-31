From: "rootcoder007" <rootcoder007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] noqtis: init at 0.1.4
Date: Sat, 31 Oct 2026 11:54:26 +0000
Message-ID: <581383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581383
X-GitHub-Login: rootcoder007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [NOQTIS](https://github.com/rootcoder007/noqtis) 0.1.4, and adds me to the maintainer list.

NOQTIS (Notary Of Quantum-safe Traceable Inputs and Seals) is a C11 library and command-line tool for post-quantum signatures (ML-DSA, SLH-DSA, hybrid ML-DSA + Ed25519), key encapsulation (ML-KEM, HQC), SHA-2/SHA-3, and signed, sealed records of the input files an analysis used. It has no third-party dependencies: the derivation needs only `cmake` at build time.

### The derivation

- `pkgs/by-name/no/noqtis/package.nix`, built from the `v0.1.3` tag with `fetchFromGitHub`.
- Shared library by default; static when the host platform is static (`NQSHARED`).
- `NQOSSL=OFF`, so the build never looks for OpenSSL (it is only an optional cross-check in the project's own CI), and `NQWERROR=OFF`, so a newer compiler's new warnings cannot break the build.
- `doCheck = true` runs the project's ctest suite, which includes the NIST ACVP vector sets.
- `versionCheckHook` checks `noqtis --version`; `nix-update-script` handles later releases.
- License `asl20` with `llvm-exception` (SPDX `Apache-2.0 WITH LLVM-exception`).

## Things done

- Built on platform:
  - [x] aarch64-linux
  - [ ] x86_64-linux
  - [ ] aarch64-darwin
  - [ ] x86_64-darwin (dropped by nixpkgs 26.11)
- Tested, as applicable:
  - [x] the package's own test suite (`doCheck = true`, ctest)
  - [x] `versionCheckHook` (`noqtis --version`)
- [x] Formatted with `nixfmt`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) and [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)

The aarch64-linux build is `nix-build -A noqtis` against this branch, test suite included, in [this run](https://github.com/rootcoder007/noqtis/actions/runs/41300314966).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581383
base-commit: d357a2b54f0b6dc4aeb4e993190a52cf151b6f24
