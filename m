From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linuxPackages.lkrg: fix build with linux 7.2
Date: Tue, 29 Sep 2026 20:40:43 +0000
Message-ID: <568376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568376
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LKRG 1.0.1 fails to compile against Linux 7.2 (`implicit declaration of function 'strncpy'`), so `linuxPackages_latest.lkrg` is currently broken. This pulls in the two upstream commits that fix it:

- lkrg-org/lkrg@72495a45d85ca9c1881f7b5ac34837b2948b0a22 "Fix build with kernel-7.2"
- lkrg-org/lkrg@ae1edab2984db76969343e1c4661a3103fbe0566 "Use `memcpy()` instead of `str(ns)cpy()`"

Both can be dropped with the next LKRG release.

The second commit adds me as a maintainer of the package, as I am working on a NixOS module for it.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Built `linuxPackages.lkrg` (6.18), `linuxPackages_latest.lkrg` (7.2), `linuxKernel.packages.linux_6_12.lkrg` and `linuxKernel.packages.linux_5_10.lkrg`.

This change was written with the assistance of Claude Code; I reviewed and tested it myself.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568376
base-commit: f11be3deb379e135ad009ced489b82a2527c2fec
