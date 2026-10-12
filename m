From: "OriOnChip" <OriOnChip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/blocky: fix network resolution
Date: Mon, 12 Oct 2026 15:42:49 +0000
Message-ID: <573252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573252
X-GitHub-Login: OriOnChip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request changes  the ordering of the blocky systemd service. I have added `after` directive to the resulting service config with "network-online.target".

It fixes the problem I encountered where blocky starts before network stack is up and is unable to e.g. resolve upstream DNS providers.

Previously, it was declared that blocky systemd service "wants" `network-online` target but it does not imply that blocky will have internet connectivity at startup unless service ordering with `after` is also used.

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
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573252
base-commit: 50c48d506670a7968e886db08b643de131e4a7b2
