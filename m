From: "crimeminister" <crimeminister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sema: init at 2.0.0
Date: Wed, 18 Nov 2026 22:26:22 +0000
Message-ID: <590123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590123
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial packaging of [Sema](https://sema-lang.com) (`2.0.0`), a Lisp dialect with first-class LLM primitives, along with a NixOS module (`programs.sema` and `services.sema-notebook`), NixOS VM test, and 26.11 release note.

Changes included:
- `sema: init at 2.0.0` (`pkgs/by-name/se/sema/package.nix`)
  - Builds `sema` (`sema-lang`) from `v2.0.0` via `rustPlatform.buildRustPackage`, runs workspace Cargo tests (skipping 22 sandbox-incompatible tests via `checkFlags`), and enables `versionCheckHook`.
- `nixos/sema: init at 2.0.0` (`nixos/modules/programs/sema.nix`, `nixos/tests/sema.nix`)
  - Adds `programs.sema` and `services.sema-notebook` options, plus a NixOS VM test verifying `sema --version` and `sema-notebook.service` listening on port `8888`.
- `nixos/doc/rl-2611: add programs.sema` (`nixos/doc/manual/release-notes/rl-2611.section.md`)
  - Documents `programs.sema` and `services.sema-notebook` under New Modules.

PR summary assisted by Antigravity CLI (Gemini 4 Hydrogen).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590123
base-commit: a9ec83ea40c334316f7c5a8efd32f6188a081de5
