From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/network-interfaces-systemd: drop duplicate wake-on-LAN link generator
Date: Sun, 11 Oct 2026 16:30:39 +0000
Message-ID: <572878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572878
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`networking.interfaces.<if>.wakeOnLan.enable = true` currently emits a `.link` unit whose `[Match]` section carries an invalid `name=` key next to the correct `OriginalName=`, making udevd log `Unknown key 'name' in section [Match], ignoring` on every (re)load.

The whole `links` block in `network-interfaces-systemd.nix` duplicates what the shared generator in `network-interfaces.nix` ("Wake-on-LAN configuration is shared by the scripted and networkd backends") already emits for both backends — with the correct `matchConfig.OriginalName` and the same `WakeOnLan` policy. Dropping the block removes the warning without any functional change.

Full analysis and reproduction steps: #572877.

## Things done

- [ ] Built out of tree / platform independent code (no build in this change — NixOS module only)
- [x] Tested via the NixOS module system: evaluated a minimal `networking.useNetworkd` host with `wakeOnLan.enable` — before: `matchConfig = { OriginalName = "eno1"; name = "eno1"; }`; after: `matchConfig = { OriginalName = "eno1"; }`, `WakeOnLan=magic` unchanged
- [ ] Tested via one or more NixOS test(s) if existing and covered by the change
- [x] Tested compilation of expressions that reference the changed module (`nixos-rebuild build`/`dry-activate` eval of a networkd host)
- [ ] Tested basic functionality and all new features (Wake-on-LAN wake-up verified working on the machine where the log noise was observed, both before and after carrying this change locally)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572878
base-commit: 99c16845b84f5f46508e5a26d3a33a1d7a840604
