From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Mon, 20 Apr 2026 13:15:19 +0000
Message-ID: <511735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `goose-cli` from 1.28.0 to 1.47.0 and adds `goose-desktop` at 1.47.0 on `x86_64-linux`.

Upstream release: https://github.com/aaif-goose/goose/releases/tag/v1.47.0

**Breaking:** upstream removed the `goose-server` crate, so `goosed` is no longer built or installed. The CLI package now installs only `goose`; the desktop package bundles that binary and starts its backend with `goose serve`.

CLI packaging changes were contributed by @asiantuntija in #552895 and are preserved with their authorship. The desktop adaptation is also preserved as their commit, based on the original desktop init in this PR. @asiantuntija has joined the maintainer list for both packages.

Other packaging changes:

- Drops the obsolete Xenova tokenizer fetches after upstream moved to `tiktoken-rs`.
- Updates test skips to the current suite and documents the remaining process-global-state races.
- Adds `gitMinimal` for plugin tests that create Git repositories.
- Builds the desktop with Node.js 24, pnpm 10, and Electron 43.
- Builds `@aaif/goose-sdk` before packaging and supplies the ACP schema files at the path expected by `generate-schema.ts`.
- Ships `goose` outside `app.asar` and injects its Nix store path because a system Electron's `process.resourcesPath` points at Electron's resources, while packaged mode rejects `GOOSE_BINARY`.
- Disables Electron auto-updates so updates remain Nix-managed.
- Adds a desktop smoke test that checks the launcher and bundled `goose --version`.

Lightweight checks on current head `f4702a924d4f`:

- `nix eval --raw -f . goose-cli.version` -> `1.47.0`
- `nix eval --raw -f . goose-desktop.version` -> `1.47.0`
- `nix-instantiate -A goose-cli` / `goose-desktop`
- `nix build -f . goose-cli.cargoDeps` and `goose-desktop.pnpmDeps` (FODs match)
- `./ci/nixpkgs-vet.sh master` passed

Heavy builds run on GitHub workers after this push.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

**AI disclosure:** prepared with assistance from OpenAI GPT-5.6 and Claude. Source inspection, packaging changes, and worker orchestration were AI-assisted; the current heavy-build results remain pending.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/511735
base-commit: 6846d66d0536102ebe13c0429d3115cd95c602c9
