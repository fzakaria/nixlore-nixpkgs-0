From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jetbrains.updater: cleanup 'ruff' diagnostics
Date: Sun, 11 Oct 2026 23:16:16 +0000
Message-ID: <573005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573005
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial cleanup; I went through ruff linting & formatting diagnostics locally. I was able to resolve all except two:

1. We have [an `except Exception` catch](https://github.com/NixOS/nixpkgs/pull/573005/changes#diff-2a4af2e6c083d55e36aa35d65544de545e7a681340416de885811ed477f80476R96), which is too broad for ruff's taste. Suppressed the diagnostic.
1. Ruff does not understand `nix-shell`'s [multiline shebang](https://github.com/NixOS/nixpkgs/pull/573005/changes#diff-19c7e834af395793e5765cbc273f47d148da7a9ed8d6c20e3b71fb5e0d05e10eR2). I cannot suppress this without a `pyproject` or ruff config file, but it's not too invasive.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Checked the update script still runs: `./pkgs/applications/editors/jetbrains/updater/main.py`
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

Stack created with GitHub Stacks CLI <https://github.com/github/gh-stack> • Give Feedback 💬 <https://gh.io/stacks-feedback>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573005
base-commit: 1f4c563e0090f96a675bf1806c3c7ea3ae797bb5
