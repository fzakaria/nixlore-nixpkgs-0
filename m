From: "RiversJin" <RiversJin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/plasma-login-manager: use display-manager.service to prevent session kill on switch
Date: Sat, 21 Mar 2026 07:16:01 +0000
Message-ID: <501863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501863
X-GitHub-Login: RiversJin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The Plasma Login Manager (PLM) NixOS module currently uses `systemd.packages` to import the upstream `plasmalogin.service` unit, which has `Alias=display-manager.service`. This alias causes systemd to create a `ConsistsOf` dependency between `graphical.target` and `plasmalogin.service`. When `switch-to-configuration` restarts `graphical.target` during `nixos-rebuild switch`, PLM gets stopped as a side effect, killing the active user session.

## Changes

- Remove `systemd.packages = [ cfg.package ]` to avoid importing the upstream `plasmalogin.service` unit (and its problematic alias)
- Use NixOS's standard `display-manager.service` via `services.displayManager.execCmd` instead
- Force `systemd.services.display-manager.enable = true` (because `default.nix` disables it when no known DM like SDDM/GDM is detected)
- Add PLM to `display-manager.service`'s PATH and replicate the upstream unit's `After=` and `Conflicts=` directives
- Remove the now-unnecessary `systemd.services.plasmalogin` block

This follows the same pattern used by SDDM and GDM modules, which also use the NixOS `display-manager.service` wrapper. The `display-manager.service` has `restartIfChanged = false` and `stopIfChanged = false` by default, preventing it from being killed during system activation.

## Testing

Tested on a NixOS system running KDE Plasma 6 with Plasma Login Manager. After this change:
- PLM starts correctly via `display-manager.service`
- `nixos-rebuild switch` no longer kills the active user session
- Auto-login continues to work

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501863
base-commit: fc13f912eba083c87459c3705a45b278f7e4d0fc
