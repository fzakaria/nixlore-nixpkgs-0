From: "ranaumarnadeem" <ranaumarnadeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opentestability: init at 0.0.1
Date: Fri, 10 Jul 2026 08:40:17 +0000
Message-ID: <540249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540249
X-GitHub-Login: ranaumarnadeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `opentestability` at 0.0.1 — a gate-level DFT toolkit: SCOAP/COP testability analysis, reconvergence-aware scoring, and automated test-point insertion over Yosys JSON netlists, built around a compiled Cython SCOAP kernel.

Upstream: https://github.com/ranaumarnadeem/OpenTestability (Apache-2.0). The project also ships its own flake; this packages a tagged release (`v0.0.1`) for nixpkgs.

Packaged as `buildPythonApplication` (the primary artifact is the `opentest` CLI; `meta.mainProgram` is set). `pythonImportsCheck` forces the compiled `_kernels` extension to load, and the check phase runs the unit + integration suites (the unit tests bit-exactly verify the Cython kernel against a pure-Python reference).

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Built the package via `callPackage` against a pinned nixpkgs (24.11) on x86_64-linux — build + `checkPhase` pass (1211 passed / 2 skipped). Upstream flake CI (the same test suite) is green on Linux and macOS. I do **not** have a local nixpkgs checkout, so I have **not** run `nixpkgs-review`; happy for a committer to run it.
- [x] `nix-build` equivalent (callPackage) succeeds.
- [x] Nixpkgs formatting (`nixfmt-rfc-style`) applied.
- [x] `meta` complete: description, homepage, changelog, license (asl20), mainProgram, platforms (linux + darwin).
- `maintainers` is empty for now — I (the upstream author, GitHub `ranaumarnadeem`) am glad to add myself to `maintainers/maintainer-list.nix` if that's preferred before merge.

## Notes for reviewers

- macOS is advertised in `meta.platforms` and CI-tested upstream, but I built only on x86_64-linux here.
- System-level tests are intentionally excluded from `checkPhase` (they write to a project-relative output dir); the compiled kernel and end-to-end SCOAP/COP/TPI paths are covered by the unit + integration suites that do run.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540249
base-commit: d2705b8aa4e85bc8cdc29a2a00665b38c21fc9a3
