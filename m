From: "roman-16" <roman-16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-vault: init at 1.0.0
Date: Tue, 11 Aug 2026 13:25:50 +0000
Message-ID: <551493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551493
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[git-vault](https://github.com/roman-16/git-vault) is transparent encryption for git: secrets stay ordinary files in the worktree, while the repository holds one opaque file that hides their contents as well as their names, paths and directory structure. Plain git commands keep working, and the vault key is wrapped per recipient with [age](https://age-encryption.org).

Notes: the upstream test suite runs in the check phase and needs only `gitMinimal`; man pages and completions come from the built binary, guarded so cross-compilation still works; no `git` wrapper, since git prepends its own `libexec/git-core` to `PATH` for subcommands, hooks and filters, and the `core.fsmonitor` hook installed by `git vault init` runs on every `git status` under a 2 ms upstream budget.

Produced with LLM assistance (pi 0.84.1, claude-opus-5), reviewed and verified by me, per the [automation/AI policy]; the commit carries the `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551493
base-commit: e99d0bffd2a4cafb19335ea4ec95edc9ca23a0a4
