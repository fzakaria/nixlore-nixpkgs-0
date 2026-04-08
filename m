From: "michaelbrusegard" <michaelbrusegard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/netbird: fix login service false-positive status match
Date: Wed, 08 Apr 2026 23:49:10 +0000
Message-ID: <508113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508113
X-GitHub-Login: michaelbrusegard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
The `netbird-default-login.service` oneshot greps for `'Connected|NeedsLogin'` in `netbird status` output to detect when the daemon is ready for setup-key login. However, `netbird status` always includes a line like:
Peers count: 0/0 Connected
This matches `Connected` before the management connection reports `NeedsLogin`, causing the loop to exit immediately. The subsequent `NeedsLogin` check fails, so the setup key is never sent to the daemon.
## Fix
Match `Management: Connected` instead of bare `Connected`. The `Management:` prefix ensures only the management status line matches, not the peers summary.
## Testing
Diagnosed from live service logs on a self-hosted NetBird deployment with `login.enable = true`. The unpatched login service exited without authenticating due to the false grep match. The fix has not been end-to-end tested yet.
## Things done
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/508113
base-commit: 07c9551d3f0e254f68be37b5274da779d4f992ac
