From: "hendr1km" <hendr1km@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild boot --flake fails in systemd.unit=rescue.target, but manual switch-to-configuration boot works
Date: Sun, 01 Mar 2026 11:03:46 +0000
Message-ID: <495490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495490
X-GitHub-Login: hendr1km
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/1b09aa431ce1f4d384979a2aa7b402a81d95c971/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py#L689-L700

I recovered a NixOS system booted into a minimal rescue environment using:

systemd.unit=rescue.target

In this environment, systemd is not fully running (no system bus / D-Bus). The root filesystem and /nix and /boot are mounted read-write.

Building the system with flakes works without issues (build it without a a network connection) and produces a valid ./result symlink.

Manually activating the system boot works as expected:

./result/bin/switch-to-configuration boot

And prints 

not checking switch inhibitors (action = boot)

While this does not work:

nixos-rebuild boot --flake .#pc

Failed to connect to system scope bus via local transport: No such file or directory
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK —-collect os-system-nixos-26.05.20260223.2fc6539/bin/switch-to-configuration boot' returned non-zero exit. 

 Is this the expected behaviour?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495490
