From: "FazalAAli" <FazalAAli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] surfshark: init
Date: Wed, 11 Mar 2026 00:14:20 +0000
Message-ID: <498676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498676
X-GitHub-Login: FazalAAli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds the [Surfshark VPN client](https://surfshark.com) for Linux.

Surfshark is a proprietary VPN client distributed as a Debian package. It consists of an Electron-based GUI and two GJS (GNOME JavaScript) daemons that manage VPN tunnels via OpenVPN/WireGuard.

## Structure

- `pkgs/by-name/su/surfshark/package.nix` — unpacks the upstream `.deb`, patches GJS daemon shebangs, installs systemd units with corrected store paths, and wraps the Electron binary
- `nixos/modules/services/networking/surfshark.nix` — NixOS module that wires up the system and user daemons, including the `GI_TYPELIB_PATH` needed by the GJS daemon to import NetworkManager typelibs

## Testing

Tested on `x86_64-linux` (NixOS 25.11):
- `nix build .#surfshark` builds successfully
- `services.surfshark.enable = true` activates both `surfsharkd2.service` (system) and `surfsharkd.service` (user)
- GUI launches and connects successfully

## Checklist

- [x] Package builds on `x86_64-linux`
- [x] `meta.license = lib.licenses.unfree`
- [x] `meta.sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ]`
- [x] Maintainer entry added in a separate commit
- [x] NixOS module added to `module-list.nix`
- [x] `dontStrip = true` (Electron binary)
- [x] Formatted with `treefmt`
- [x] IP Changes when connected to VPN

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498676
base-commit: d5eb8dca28f5be580c26f8fcb2ec4ec4215e9102
