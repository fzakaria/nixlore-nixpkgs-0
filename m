From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [Backport release-25.11] open-webui: 0.8.12 -> 0.9.5
Date: Sat, 16 May 2026 13:04:15 +0000
Message-ID: <520908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520908
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of open-webui `0.8.12 -> 0.9.5` to `release-25.11`. Cannot be performed via the backport bot because the structural refactor (`rec` → `finalAttrs`) was skipped at backport time (release-25.11 did not yet support the `finalAttrs:` argument form for `buildPythonApplication`), so the chain of master PRs no longer applies cleanly. The release branch now supports `finalAttrs:` ([`pkgs/development/interpreters/python/mk-python-derivation.nix:122-123`](https://github.com/NixOS/nixpkgs/blob/release-25.11/pkgs/development/interpreters/python/mk-python-derivation.nix#L122-L123)), making the bump feasible.

Each commit on this branch is a `-x` cherry-pick of a single commit that landed on `master` through a PR, so the chain mirrors master's `open-webui` history one-for-one:

| Commit | Master PR | Master commit |
|---|---|---|
| `python3Packages.datasets_3: init at 3.6.0` | [#509699] | `b1775fcb` |
| `open-webui: Add datasets_3 dependency local transformers text-to-speech (TTS)` | [#509699] | `b13c4240` |
| `open-webui: 0.8.12 -> 0.9.1` | [#512099] | `ea18c327` |
| `open-webui: 0.9.1 -> 0.9.2` | [#513297] | `ba2918e3` |
| `open-webui: 0.9.2 -> 0.9.4` | [#518569] | `be503645` |
| `open-webui: 0.9.4 -> 0.9.5` | [#519425] | `ec1841e7` |

The only manual conflict resolution was in the `0.8.12 -> 0.9.1` cherry-pick, where the `rec` → `finalAttrs` refactor's context lines collided with the previously-cherry-picked `datasets_3` dep addition; resolved by adopting the master `0.9.1` file state and re-inserting the `datasets_3` line that `b13c4240` had already added. After the chain finishes, `pkgs/by-name/op/open-webui/package.nix`, `pkgs/by-name/op/open-webui/update.sh`, and `pkgs/development/python-modules/datasets/3.nix` are **byte-for-byte identical to `master`**.

[#509699]: https://github.com/NixOS/nixpkgs/pull/509699
[#512099]: https://github.com/NixOS/nixpkgs/pull/512099
[#513297]: https://github.com/NixOS/nixpkgs/pull/513297
[#518569]: https://github.com/NixOS/nixpkgs/pull/518569
[#519425]: https://github.com/NixOS/nixpkgs/pull/519425

## Fixes

This backport resolves the following open-webui security-tracker issues, all patched in `<= 0.9.5`: fixes #520811, fixes #520812, fixes #520813, fixes #520814, fixes #520815, fixes #520817, fixes #520818, fixes #520819, fixes #520820, fixes #520821, fixes #520822, fixes #520823, fixes #520824, fixes #520825, fixes #520826, fixes #520827, fixes #520828, fixes #520829, fixes #520830, fixes #520831, fixes #520833, fixes #520834, fixes #520835, fixes #520836, fixes #520837, fixes #520838, fixes #520841, fixes #520843, fixes #520844, fixes #520845, fixes #520848, fixes #520849, fixes #520850, fixes #520851, fixes #520852, fixes #520855, and fixes #520856.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` — `open-webui --help` returns 0 and shows the expected `main`/`serve`/`dev` subcommands.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

cc @shivaraj-bh

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520908
base-commit: 6158c031aafdb29feb716d788c4134c29690785a
