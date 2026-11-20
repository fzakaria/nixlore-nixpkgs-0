From: "gerrydoro" <gerrydoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: NixOS module and tests
Date: Fri, 20 Nov 2026 02:29:43 +0000
Message-ID: <590712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590712
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Overview

This PR adds a NixOS module for [opencode](https://opencode.ai/), an AI coding agent.

**NixOS module** (`nixos/modules/services/misc/opencode.nix`):
- Multiple named server instances via `services.opencode.servers.<name>`
- Secure authentication: password via systemd `LoadCredential` (passwordFile) or plaintext (password); no unauthenticated mode
- Per-instance JSONC settings written to `/etc/opencode-<name>/opencode/opencode.jsonc`
- Isolated state directory at `/var/lib/opencode-<name>` for database, logs, sessions
- Optional firewall integration per instance
- Version enforcement: requires opencode 2.x (refuses older at evaluation)

**NixOS test** (`nixos/tests/opencode.nix`):
- Two VMs covering both password modes, settings, state directory, basic auth, and custom user/group

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590712
base-commit: b25594d191fbfc0c42b2f128817a07c9ad9d1347
