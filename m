From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking issue] nsresourced/mountfsd enablement
Date: Sat, 03 Oct 2026 14:31:51 +0000
Message-ID: <569856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569856
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nsresourced/mountfsd enablement relies on making systemd dependent on the Linux kernel.

Making systemd dependent on the Linux kernel requires ensuring that dependents of systemd migrates to systemdLibs and use late binding as much as possible to avoid taking regular mass rebuilds as the kernel upgrades.

This tracks all the work to achieve this:

## Migrating to `systemdLibs`

- #569782
- https://github.com/NixOS/nixpkgs/pull/569805
- https://github.com/NixOS/nixpkgs/pull/569806
- https://github.com/NixOS/nixpkgs/pull/569807
- https://github.com/NixOS/nixpkgs/pull/569808
- https://github.com/NixOS/nixpkgs/pull/569809
- https://github.com/NixOS/nixpkgs/pull/569810
- https://github.com/NixOS/nixpkgs/pull/569811
- https://github.com/NixOS/nixpkgs/pull/569812
- https://github.com/NixOS/nixpkgs/pull/569813
- https://github.com/NixOS/nixpkgs/pull/569814
- https://github.com/NixOS/nixpkgs/pull/569815
- https://github.com/NixOS/nixpkgs/pull/569816
- https://github.com/NixOS/nixpkgs/pull/569817
- https://github.com/NixOS/nixpkgs/pull/569818
- https://github.com/NixOS/nixpkgs/pull/569819
- https://github.com/NixOS/nixpkgs/pull/569820
- https://github.com/NixOS/nixpkgs/pull/569821

Missing: pdns*, unifi and ds4u and staging dependencies. (upcoming)

## Migrating to late-binding as much as possible

An upcoming treewide.

## Migrating to `systemdBuildTools` / `systemd`

An upcoming treewide.

## Enabling `nsresourced` / `mountfsd` via `linuxPackages.systemd`

- https://github.com/NixOS/nixpkgs/pull/569786
- https://github.com/NixOS/nixpkgs/pull/569853

## Enabling `nsresourced` / `mountfsd` by default in NixOS

- https://github.com/NixOS/nixpkgs/pull/569868

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569856
