From: "palkx" <palkx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] discord: 1.0.161 -> 1.0.164
Date: Fri, 23 Oct 2026 10:07:23 +0000
Message-ID: <577742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577742
X-GitHub-Login: palkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refresh upstream distro manifests and hashes for stable, PTB, Canary, and Development on Linux and macOS using `pkgs/by-name/di/discord/update.py`.

Discord update notes: https://discord.com/blog/discord-update-october-22-2026

Linux: stable 1.0.161 -> 1.0.164, PTB 1.0.218 -> 1.0.220, Canary 1.0.2180 -> 1.0.2301, Development 1.0.1014 -> 1.0.1017. The macOS variants are updated as well.

Verification: `nix-instantiate --eval --strict` confirmed all four Linux package versions; the stable Linux `full.distro` was fetched successfully with its pinned hash; `git diff --check` passed. `nixpkgs-review` built all four Linux Discord channels and all five `discord.passthru.tests` variants on x86_64-linux. Both `Discord` and `discord` in the stable packages bin directory exited successfully with `--version --no-sandbox` using an isolated config directory; this is not a graphical/UI test. No Discord-specific NixOS test exists, and lib/core-function tests do not apply to a package source update.

Automation disclosure: This PR description and the update commit were prepared with OpenCode (openai/gpt-6-sol), using the package updater for the pinned sources. Human review is needed before marking this draft ready.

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
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577742
base-commit: 63014b5ececdd5ccd9a5d3a41405fb5cf39db83d
