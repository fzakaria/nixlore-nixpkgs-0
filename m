From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] level-zero: Fix NixOS GPU driver lookup
Date: Sun, 10 Aug 2025 06:10:11 +0000
Message-ID: <432446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432446
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

This update will fix a MAJOR issue in utilizing Intel GPUs for NixOS. It took us few weeks to arrive to this beautiful 12 LOC fix for every `nix develop` and removes the need for declaring this lookup explicitly in `devShell`s and `mkDerivation`s considering `setup-hooks` gets executed on every `nix develop` when `flake.nix` has `level-zero` in `buildInputs`: https://github.com/intel/llvm/issues/19751

Also, potential upcoming `oneAPIPackages.llvm` (just like `rocmPackages.llvm`) compiler could provide this behavior to all binaries & development environments without needing any changes to a projects `flake.nix`, since `intel/llvm` compilation requires this `level-zero` nixpkgs as a dependency.

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/432446
base-commit: 01b6809f7f9d1183a2b3e081f0a1e6f8f415cb09
