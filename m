From: "MasterofNull" <MasterofNull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/lore-sync: init
Date: Wed, 25 Mar 2026 04:56:39 +0000
Message-ID: <503257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503257
X-GitHub-Login: MasterofNull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add a new NixOS module for synchronizing kernel patches from lore.kernel.org.

## Features

- Periodic sync from kernel mailing list archives via public-inbox
- Support for 14 kernel subsystems:
  - `dri-devel` - DRM/Graphics
  - `netdev` - Networking
  - `linux-fsdevel` - Filesystems
  - `linux-mm` - Memory management
  - `linux-security-module` - LSM
  - `linux-hardening` - KSPP hardening
  - `rust-for-linux` - Rust kernel development
  - `linux-block`, `linux-btrfs`, `linux-ext4`, `linux-xfs` - Storage
  - `linux-usb`, `linux-pci` - Hardware
- Optional public-inbox/lei support for full mbox archives
- Fallback to Atom feeds for lightweight sync
- Automatic index generation
- Full systemd hardening (DynamicUser, sandboxing)

## Motivation

Kernel developers and security teams need to track upstream patch discussions. This module provides an automated way to sync patches from lore.kernel.org, the official Linux kernel mailing list archive.

## Example Usage

Basic setup:
```nix
services.lore-sync = {
  enable = true;
  subsystems = [ "linux-hardening" "rust-for-linux" ];
};
```

Full configuration:
```nix
services.lore-sync = {
  enable = true;
  subsystems = [ "dri-devel" "netdev" "rust-for-linux" ];
  interval = "6h";
  lookbackDays = 14;
  useLei = true;  # Use public-inbox for full mbox
};
```

## Use Cases

- Kernel developers tracking patch discussions
- Security teams monitoring hardening patches (KSPP)
- Anyone following Rust-for-Linux development
- Maintainers tracking filesystem/driver patches

## Checklist

- [x] Module follows nixpkgs conventions
- [x] Options have descriptions and examples
- [x] systemd service is hardened (DynamicUser, sandboxing)
- [x] Added to nixos/modules/module-list.nix
- [ ] Documentation (can add if requested)
- [ ] NixOS test (can add if requested)

## Related

- lore.kernel.org: https://lore.kernel.org/
- public-inbox: https://public-inbox.org/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503257
base-commit: bdd0b60b21e7acc731931dd3a4ee138ac30cf8a3
