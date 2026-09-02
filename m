From: "victorhooi" <victorhooi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] atuin: 18.19.0 -> 18.21.0
Date: Wed, 02 Sep 2026 13:04:16 +0000
Message-ID: <559134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559134
X-GitHub-Login: victorhooi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps atuin from 18.19.0 to 18.21.0, spanning three upstream Atuin releases.

Resolves https://github.com/NixOS/nixpkgs/issues/558566

Atuin changelogs:
- https://github.com/atuinsh/atuin/releases/tag/v18.20.0
- https://github.com/atuinsh/atuin/releases/tag/v18.20.1
- https://github.com/atuinsh/atuin/releases/tag/v18.21.0

Two things beyond the mechanical bump:

- **`postPatch` dropped.** Upstream removed the two `atuin-pty-proxy` integration tests that spawned `/bin/cat` in 18.20.0 (https://github.com/atuinsh/atuin/pull/3988), so `substituteInPlace` now aborts on the missing files. This is what made the r-ryantm attempt at 18.20.1 fail in `patchPhase` (https://nixpkgs-update-logs.nix-community.org/atuin/2026-08-27.log).
- **Needs rustc 1.98.** Upstream raised its MSRV to 1.98 in 18.20.0 (https://github.com/atuinsh/atuin/pull/3964). rustc 1.98 is in `staging` via https://github.com/NixOS/nixpkgs/pull/554749 but not yet on `master`, so this PR stays a draft until it lands. On current master the build stops at cargo's MSRV check:

  ```
  error: rustc 1.97.1 is not supported by the following packages:
    atuin@18.21.0 requires rustc 1.98.0
  ```
18.20.1 also gives the Nushell up-arrow keybinding a unique name (https://github.com/atuinsh/atuin/pull/3975), which silences the `shared_keybindings_name` warning Nushell 0.115 prints on every shell start. Yay!!!

Automation/AI policy disclosure: the research, this derivation change and this description were drafted with Claude Code (Claude Fable 5.1) and reviewed by me; the commit carries an `Assisted-by:` trailer. `nix-update` computed the hashes, and both were re-verified by building `atuin.src` and `atuin.cargoDeps`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin (blocked on rustc 1.98 reaching master; will update)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/559134
base-commit: 1878dc7d7d30b55a6fc81677e6d2af96b2b05c4f
