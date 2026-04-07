From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Tue, 07 Apr 2026 18:19:39 +0000
Message-ID: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 * the very first commit makes the systemd-initrd module (more specifically: an assertion in it) evaluate, even if the module for the scripted, legacy, initrd isn't being evaluated.

* the bulk of the remaining commits mechanically guard cross-module reads with `or <default>` clauses, where the fallback matches the declared default of each option. That's mostly `or false`, but not always, see commits.

* the last four commits cover four reads whose declared default depends on other config (e.g. `!config.boot.initrd.systemd.enable` for `boot.initrd.network.flushBeforeStage2`), so a literal fallback can't capture it. We use `options ? X && config.X` here, so that it evaluates to the real, declared default when the module is loaded, and false otherwise.
test
All of this is deliberately kept simple and boring in the hopes of making reviews easier and minimizing risk.

 It's another small step towards evaluating NixOS from a potentially much smaller set of modules. (see https://github.com/NixOS/nixpkgs/pull/507740)

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/507676
base-commit: 9dafbb93322c8d112c1675d71edfe03cff231f61
