From: "samiuens" <samiuens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] umlcraft: init at 0.17.0
Date: Mon, 02 Nov 2026 19:02:47 +0000
Message-ID: <582355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582355
X-GitHub-Login: samiuens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UML modeling tool written in Rust with GPUI: class, sequence, activity, state machine and other diagrams, Astah `.asta` projects, structograms, and source import from Java, C#, C++ and Python. MIT or Apache-2.0.

Homepage: https://github.com/udvlp/UmlCraft
Changelog: https://github.com/udvlp/UmlCraft/blob/v0.17.0/CHANGELOG.md

Two commits:

- `maintainers: add samiuens`: adds me to the maintainer list.
- `umlcraft: init at 0.17.0`: `rustPlatform.buildRustPackage` at `pkgs/by-name/um/umlcraft/`, based on upstream's own [`packaging/nix/package.nix`](https://github.com/udvlp/UmlCraft/blob/main/packaging/nix/package.nix), switched to `fetchFromGitHub` on the release tag and `cargoHash`. It builds `umlcraft` (the app) and `umlcraft-cli` (an MCP server) and installs the desktop entry, icon, AppStream metadata and MIME type. Vulkan, Wayland and libGL are added to the RPATH because GPUI loads them at run time. `doCheck` is off because some workspace tests need Astah's files, which the sandbox lacks. `versionCheckHook` checks `umlcraft-cli --version`, since `umlcraft` itself opens a window. `nix-update-script` is set for updates.

AI disclosure: the package expression and this description were drafted with Claude Code (Claude Opus 5.5); I reviewed, built and tested them myself. Both commits carry an `Assisted-by:` trailer.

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
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582355
base-commit: 55f27947ec82e39df1e98de842864220781f9df0
