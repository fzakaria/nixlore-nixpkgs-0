From: "gerrydoro" <gerrydoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opengym: init at 1.4.6
Date: Thu, 19 Nov 2026 23:37:54 +0000
Message-ID: <590663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590663
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119233754.TlyoG1Xyq1cwbYMIT94R43xz7zcrN22-dW0MSBrVTpo@z>

## Overview

This PR adds packages for [openGym](https://github.com/DuarteSantos8/openGym), a self-hosted gym and body-weight tracker, at version 1.4.6, together with a NixOS module to run it.

**Packages** (`pkgs/by-name/op/opengym/`):
- `opengym` — the API server: passkey (WebAuthn) authentication, AI coach, media uploads
- `opengym.passthru.frontend` — the built PWA; the exercise stills and animations are staged into `exercise-media/` at build time, so nothing is fetched at runtime
- `opengym.passthru.mcp` — the MCP server for LLM clients: a stdio bridge that reads a profile's routines, workouts and body-weight log from the server's data directory and logs workouts through your own server. It runs the app's own training helpers, so the package ships `frontend/src/lib` and `api/coach/core` beside it, mirroring `mcp/Dockerfile`

**NixOS module** (`nixos/modules/services/web-apps/opengym.nix`):
- Hardened systemd units for the API server and the MCP server
- Passkey authentication (configurable rpId, origin, rpName), plus invite-only, first-user-admin, password login, guest mode and trust-proxy options
- AI Coach with a configurable job timeout for slow local models
- Media uploads tuning (quota, size limits, GC grace, rate limiting)
- Audit logging with IP recording modes (off, net, full) and VAPID for push notifications
- Webhook private-IP allowlist and a default language for the sign-in screen
- `environment`/`environmentFile` escape hatches (mutually exclusive)
- Optional nginx virtual host with ACME; any web server can serve `web.root` instead
- The old media options are removed with migration hints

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590663
base-commit: e7980d3e03652291a716ffc9f987ab3865d978ab
