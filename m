From: "srieger1" <srieger1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pumpkin: install whitelist.json into the data subdirectory pumpkin reads
Date: Fri, 18 Sep 2026 18:04:59 +0000
Message-ID: <564671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564671
X-GitHub-Login: srieger1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation

Pumpkin 0.1.0 reads ban/ops/whitelist JSON from `<dataDir>/data/` (its `DATA_FOLDER` constant in `pumpkin/src/data/mod.rs`), but this module installed `whitelist.json` into the state directory root. The server therefore started with an **empty whitelist** and rejected whitelisted accounts with `multiplayer.disconnect.not_whitelisted` even though the file was present and correct. Server-side rejections are not logged, which makes this very hard to diagnose.

Reproducer (NixOS unstable, `pkgs.pumpkin 0.1.0-unstable-2026-07-25`):
1. `services.pumpkin = { enable = true; openFirewall = true; whitelist.entries = [ { uuid = "..."; name = "..."; } ]; };`
2. Connect with the whitelisted account → "not on whitelist" despite `/var/lib/pumpkin/whitelist.json` containing the correct UUID.
3. With this fix the whitelist loads and the account joins.

The fix installs the file into `${cfg.dataDir}/data/whitelist.json` (creating the `data/` subdirectory in preStart) and keeps the existing write-once semantics: in-game `/whitelist add` writes to that same path afterwards.

###### Scope
- `nixos/modules/services/games/pumpkin.nix` only: whitelist install path + `mkdir -p` for the subdirectory.

###### Things done
- [x] Added / modified [nixos tests](https://nixos.org/manual/nixos/stable/#sec-development-nixos-tests)? — no dedicated whitelist test existed; verified manually against the real server (join accepted with fix, rejected without)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), commit uses DCO sign-off
- [x] Tested against the actual upstream binary (join flow), not only eval

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564671
base-commit: 2e032a04454b525daa6c6651264aaa5d3e98cf54
