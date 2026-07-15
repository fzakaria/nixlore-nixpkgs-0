From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bankjaneo-caprine: init at 2.61.24
Date: Wed, 15 Jul 2026 18:24:57 +0000
Message-ID: <542320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542320
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the maintained [bankjaneo fork of Caprine](https://github.com/bankjaneo/caprine) as a separate `bankjaneo-caprine` package at version 2.61.24. The existing `caprine` and `caprine-bin` packages remain unchanged.

The fork adapts Caprine to Facebook's current Messenger interface. This package reuses the existing Caprine derivation while replacing the source and npm dependencies, disabling Electron Builder signing on Darwin, and using stable GitHub releases for updates. The installed app and executable remain `Caprine.app` and `caprine`, so this package is an alternative rather than a co-installable variant.

### Validation

- Built `bankjaneo-caprine` on aarch64-darwin.
- Launched `bin/caprine` with an isolated user-data directory and confirmed it remained running until terminated after the smoke test.
- Evaluated the package derivation on aarch64-linux and x86_64-linux.
- Ran the update script and confirmed 2.61.24 is the latest matching stable release.
- Ran the Nix formatter, `nix-instantiate --parse`, and the staged whitespace check.

### Automation disclosure

OpenAI Codex (GPT-5) assisted with the package expression, commit message, and pull request summary. The source and npm hashes, updater selection, formatting, evaluation, Darwin build, and launch behavior were verified as described above.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542320
base-commit: 25d63b75f3246a99b53a02c18e0fa74a57817669
