From: "gerrydoro" <gerrydoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] opengym: init at 1.4.5, NixOS module and tests
Date: Thu, 19 Nov 2026 23:37:54 +0000
Message-ID: <590663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590663
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Overview

This PR adds a NixOS module for [openGym](https://github.com/DuarteSantos8/openGym), a self-hosted workout tracker, and updates the packages to version 1.4.5.

**Packages** (`pkgs/by-name/op/opengym/`):
- `opengym-api` — API server with passkey authentication, AI coach, media uploads
- `opengym-frontend` — React PWA with bundled exercise media (stills/animations)
- `opengym-mcp` — MCP server for LLM integration (read-only stdio bridge)

**NixOS module** (`nixos/modules/services/web-apps/opengym.nix`):
- Three components: API, frontend, MCP server
- Passkey authentication (configurable rpId, origin, rpName)
- AI Coach with configurable job timeout for slow local models
- Media uploads tuning (quota, size limits, GC, rate limiting)
- nginx reverse proxy with optional Let's Encrypt (ACME)
- Environment escape hatches: `environment` and `environmentFile` (mutually exclusive)
- Full systemd hardening (NoNewPrivileges, ProtectSystem=strict, SystemCallFilter, etc.)
- Audit logging with IP recording modes (off, net, full)
- VAPID for push notifications
- Private IP allowlist for webhooks
- Auth options: invite-only, first-user-admin, password login, guest mode, trust proxy
- Default language for sign-in screen
- Deprecated old media options with migration hints

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

> Co-Authored-By: OpenCode (Nemotron 3 Ultra) <noreply@opencode.ai>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590663
base-commit: 930bfa77d4825bcfc391f022fed6f462eb999482
