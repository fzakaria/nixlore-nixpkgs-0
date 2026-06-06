From: "fred-drake" <fred-drake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] traceway-cli: init at 1.8.14
Date: Sat, 06 Jun 2026 22:27:12 +0000
Message-ID: <528966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966
X-GitHub-Login: fred-drake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `traceway`, the command-line client for the [Traceway](https://github.com/tracewayapp/traceway) observability platform (querying logs, metrics, HTTP endpoint performance, and exception groups against a Traceway instance).

Notes for reviewers:

- Pure-Go CLI (`CGO_ENABLED = 0`), built from source via `buildGoModule`. License: MIT.
- Upstream is a monorepo: the CLI lives in `cli/` and is released under slash-prefixed tags (`cli/vX.Y.Z`). `sourceRoot = "${finalAttrs.src.name}/cli"` together with `env.GOWORK = "off"` confine the build to `cli/` so the sibling Go modules (`backend/`, `frontend/`) are never discovered.
- The repo also publishes mirrored `backend/v*` tags, so `passthru.updateScript` pins `nix-update` to the `cli/` train with `--version-regex=cli/v([0-9.]+)` to avoid cross-train bumps.
- Version is injected through `ldflags` (`-X main.version`); `versionCheckHook` confirms `traceway --version` reports `1.7.33`. Shell completions for bash/zsh/fish are installed.

Built from source and ran `--version` on `x86_64-linux`, `x86_64-darwin`, and `aarch64-darwin`. `ci/nixpkgs-vet.sh` validates. `aarch64-linux` was not built locally (no builder available) and should be covered by ofborg.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/528966
base-commit: 6329149e93a98c8566c13f5ed42bee6fa1a2dfc1
