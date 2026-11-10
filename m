From: "vollate" <vollate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gui-for-singbox: 1.28.1 -> 1.29.0
Date: Tue, 10 Nov 2026 18:42:44 +0000
Message-ID: <586322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586322
X-GitHub-Login: vollate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  ## Description of changes

   Update gui-for-singbox from 1.28.1 to 1.29.0.

   Upstream release: https://github.com/GUI-for-Cores/GUI.for.SingBox/releases/tag/v1.29.0

   Remove `frontend-runtime-path.patch` and `xdg-path-and-restart-patch.patch` in favor of upstream support for per-user data directories. Update source and frontend dependency hashes.

   ### Important: existing users must migrate data or specify its location

   The default Linux data directory has changed:

   | | Previous Nix package | Upstream default |
   |---|---|---|
   | Path | `$XDG_CONFIG_HOME/GUI.for.SingBox/data` | `$XDG_DATA_HOME/GUI.for.SingBox` |
   | Fallback | `~/.config/GUI.for.SingBox/data` | `~/.local/share/GUI.for.SingBox` |

   Upstream relative implementation: https://github.com/GUI-for-Cores/GUI.for.SingBox/commit/bfa46482579125d983946e05a51aaa801a116b04

   This migration is **not automatic**. Stop the application and back up your data before moving the **contents** of the old directory into the new directory.

   Alternatively, keep the existing directory by launching with:

   ```sh
   GUI.for.SingBox --data-dir="${XDG_CONFIG_HOME:-$HOME/.config}/GUI.for.SingBox/data"
 ```

 Upstream also advises:
 - Toggle autostart off and on after upgrading or changing the data directory.
 - When downgrading to 1.28.x, reset the core runtime configuration: older versions do not recognize $APP_DATA_PATH.

 AI assistance was used to inspect upstream changes.

 - [x] Fits CONTRIBUTING.md (https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), pkgs/README.md (https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), maintainers/README.md (https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
 - [x] Follows the automation/AI policy (https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
 - Built on platform:
     - [x] x86_64-linux
     - [ ] aarch64-linux
     - [ ] aarch64-darwin
 - Tested, as applicable:
     - [x] Basic functionality of all binary files, usually in ./result/bin/.
     - [ ] Ran nixpkgs-review on this PR. See nixpkgs-review usage (https://github.com/Mic92/nixpkgs-review#usage).
     - [ ] Package tests (https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at passthru.tests.
     - [ ] NixOS tests (https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in nixos/tests (https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
     - [ ] Tests in lib/tests (https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or pkgs/test (https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
 - [x] Formatted with nixfmt.
 - [x] Ran git diff --check.
 - Nixpkgs Release Notes (https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes)
     - [x] Package update: when the change is major or breaking.
 - NixOS Release Notes (https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes)
     - [ ] Module addition: when adding a new NixOS module.
     - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586322
base-commit: 61c844a964b6aa3a8e068f22d14849eb0de9f1b4
