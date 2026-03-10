From: "FazalAAli" <FazalAAli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] surfshark: init
Date: Tue, 10 Mar 2026 23:30:16 +0000
Message-ID: <498666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498666
X-GitHub-Login: FazalAAli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds the [Surfshark VPN client](https://surfshark.com) for Linux.

Surfshark is a proprietary VPN client distributed as a Debian package. It consists of an Electron-based GUI app and two GJS (GNOME JavaScript) daemons that manage VPN tunnels via OpenVPN/WireGuard.

## Structure

- `pkgs/by-name/su/surfshark/package.nix` — unpacks the upstream `.deb`, patches GJS daemon shebangs, installs systemd units with corrected store paths, and wraps the Electron binary
- `nixos/modules/programs/surfshark.nix` — NixOS module that wires up the system and user daemons, including the `GI_TYPELIB_PATH` needed by the GJS daemon to import NetworkManager typelibs

## Testing

Tested on x86_64-linux (NixOS 25.11):
- `nix build .#surfshark` builds successfully
- `services.surfshark.enable = true` activates both `surfsharkd2.service` (system) and `surfsharkd.service` (user)
- GUI launches and connects successfully
- Upon connection, external IP changes as expected

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498666
base-commit: 777943024b8a4e7c1a44d41cdb3bddbabc12994d
