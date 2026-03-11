From: "gdw2" <gdw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] agent-of-empires: init at 1.4.5
Date: Wed, 11 Mar 2026 03:38:34 +0000
Message-ID: <498713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498713
X-GitHub-Login: gdw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `agent-of-empires` v1.4.5 a terminal session manager for AI coding agents built on tmux. The binary is named `aoe`.

- Upstream: https://github.com/njbrake/agent-of-empires
- License: MIT
- Platforms: `lib.platforms.unix`

**Build notes:** Uses `git2 = { features = ["vendored-openssl"] }` upstream; overridden with `OPENSSL_NO_VENDOR = 1` + system `openssl`, `libgit2`, and `zlib` via `pkg-config`. Shell completions (bash, fish, zsh) installed via `aoe completion <shell>`. Tests pass.

**AI disclosure:** This PR was created with the assistance of an AI coding agent (OpenCode / Claude). The package expression, hash derivation workflow, and PR text were produced with AI assistance and reviewed by the submitter.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - `./result/bin/aoe --version` → `aoe 1.4.5` (x86_64-linux via nixpkgs-review, aarch64-darwin locally)
  - Shell completions verified at `share/bash-completion/completions/aoe.bash`, `share/fish/vendor_completions.d/aoe.fish`, `share/zsh/site-functions/_aoe`
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

Web dashboard: An optional web UI variant is available via pkgs.agent-of-empires.withWeb (builds with --features serve). The React/Vite frontend is built as a separate buildNpmPackage derivation and injected via AOE_WEB_DIST (a build.rs escape hatch added upstream for Nix). passthru.npmDeps is exposed so nix-update can recompute npmDepsHash automatically.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498713
base-commit: 3b5aab53c1eb8a889f3ad25d97f003c096234a9a
