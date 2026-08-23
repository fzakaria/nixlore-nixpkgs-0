From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: migrate nixosTests to systemd-nspawn where appropriate
Date: Sun, 23 Aug 2026 06:27:52 +0000
Message-ID: <555640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555640
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/478109 was merged, we have an opportunity to start migrating tests to the new `systemd-nspawn` testing framework away from the pre-existing QEMU VM framework!

Most migrations are fairly simple:
- https://github.com/NixOS/nixpkgs/pull/534188
- https://github.com/NixOS/nixpkgs/pull/535090
- https://github.com/NixOS/nixpkgs/pull/535092

Switch out `nodes` for `containers` and build. 

## Features

The `systemd-nspawn` containers are much faster to boot and run and significantly less hardware intensive. Given these properties, there's potential to lessen the load on Hydra and reviewers' machines by migrating tests to the new `systemd-nspawn` or `containers` testing framework.

Mixing and matching between VMs and containers within the same test is also possible, see https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/containers-gateway.nix .

## Limitations

The container testing framework does not support testing things like graphical applications (x, wayland), `specialisation`s, different kernels, etc. See https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/writing-nixos-tests.section.md#virtual-machines-vs-containers-sec-nixos-test-vms-vs-containers for a more comprehensive list of differences.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555640
