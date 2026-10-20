From: "Xdavius" <Xdavius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: package xonedo and consider migrating from xone + xpad-noone
Date: Tue, 20 Oct 2026 13:40:10 +0000
Message-ID: <576408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576408
X-GitHub-Login: Xdavius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Request

Please consider packaging [xonedo](https://github.com/OpenGamingCollective/xonedo) and providing NixOS integration as an alternative to the current `xone` + `xpad-noone` setup, with a view to replacing that combination where feature coverage allows.

### Motivation

Currently, `hardware.xone.enable` blacklists `xpad` and enables `hardware.xpad-noone.enable` by default. This requires an additional out-of-tree driver to retain support for devices otherwise handled by xpad.

xonedo is a fork of dlundqvist/xone focused on Xbox One and Xbox Series X|S accessories connected through the Xbox Wireless Dongle. Upstream explicitly states that it does not disable the kernel's xpad driver.

Using xonedo alongside the in-tree xpad driver could therefore eliminate the need for xpad-noone in this configuration.

### Suggested approach

- Package xonedo for the supported kernel package sets.
- Provide a NixOS option to enable it, including the required dongle firmware.
- Keep xpad available instead of enabling xpad-noone.
- Evaluate migration from the existing options and document any differences.

### Compatibility considerations

This should not be treated as an unconditional drop-in replacement: upstream directs wired-device users to xone and Bluetooth users to xpadneo.

Before changing defaults or removing existing packages, please assess whether xpad covers the wired devices and features currently supported by xone, including accessories beyond standard gamepads.

### References

- https://github.com/OpenGamingCollective/xonedo
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/xone.nix
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/xpad-noone.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576408
