From: "Thukumo" <Thukumo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/wpa_supplicant: add extraConfigFiles to BindReadOnlyPaths
Date: Sat, 25 Apr 2026 19:28:03 +0000
Message-ID: <513435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513435
X-GitHub-Login: Thukumo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include `cfg.extraConfigFiles` in `serviceConfig.BindReadOnlyPaths` to allow the hardened service to read configuration files located outside the Nix store (e.g., in /run/agenix).

### Motivation
When `enableHardening = true` (default), `wpa_supplicant` runs in a restricted systemd sandbox. Currently, the module doesn't add paths from `extraConfigFiles` to `BindReadOnlyPaths`.

This makes it impossible to use configuration files outside the Nix store, such as secrets managed by `agenix` or `sops-nix` (typically located in `/run/agenix/`), resulting in a "No such file or directory" error.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/513435
base-commit: bfa0ee97bfe1d704019f04170f23e479ff4436a5
