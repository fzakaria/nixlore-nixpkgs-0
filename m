From: "alexandre-hallaine" <alexandre-hallaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kpmcore: External commands (mkfs, smartctl) fail due to missing PATH injection in wrapper
Date: Mon, 02 Feb 2026 03:37:59 +0000
Message-ID: <486150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486150
X-GitHub-Login: alexandre-hallaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

KDE Partition Manager (`partitionmanager`) fails to perform operations requiring external binaries (formatting partitions, reading SMART data) even though dependencies are listed in `runtimeDeps`.

Operations fail silently in the GUI or result in "Unknown file system type" errors because the backend helper cannot locate the binaries (e.g., `mkfs.btrfs`, `resize2fs`, `smartctl`).

### Steps to reproduce

1. Install `partitionmanager` on a system where `btrfs-progs` or `smartmontools` are **not** installed in `environment.systemPackages` (globally).
2. Open KDE Partition Manager.
3. Attempt to format a partition to `btrfs` (or any non-basic FS).
4. Operation fails.

### Expected behaviour

The operations should succeed, and the backend helper should be able to execute the allowed external commands defined in `runtimeDeps`.

### Screenshots

_No response_

### Relevant log output

```console
partitionmanager: "Using backend plugin: pmsfdiskbackendplugin (1)"
partitionmanager: getting temp failed for  "/dev/nvme0n1" :  No such file or directory
kpmcore_externalcommand: Error: trying to read data from device not in /dev
partitionmanager: unknown file system type  ""  on  "/dev/sda1"
```

### Additional context

### Root Cause Analysis
In `pkgs/kde/gear/kpmcore/default.nix`, the `runtimeDeps` are correctly defined and added to `trustedprefixes` (which handles the Polkit allow-list logic):

https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/gear/kpmcore/default.nix#L57

However, these dependencies are **not added to the PATH** of the wrapped binary. The helper process inherits a minimal PATH and cannot find the binaries, even if it is allowed to run them.

### Proposed Solution
Inject `runtimeDeps` into the PATH using `qtWrapperArgs`.

### System metadata

fetching path input 'path:/nix/store/vl17kg85iryyjyf114vkqzskn7s9d5x5-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 25.11 (Xantusia), 25.11.20260128.fa83fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/alexandre/.config/nix/nix.conf:/nix/store/dnqcrlx8y2zqpmcmzp8p1bysgy50myyk-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/0hf0g9hwl217fkfnn8bvs90x5yds6pmf-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/5h940qxvbxir5iy5zx6xydqblmdh3zv2-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/alexandre/.config/kdedefaults/nix/nix.conf:/nix/store/dnqcrlx8y2zqpmcmzp8p1bysgy50myyk-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/0hf0g9hwl217fkfnn8bvs90x5yds6pmf-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/5h940qxvbxir5iy5zx6xydqblmdh3zv2-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/alexandre/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/alexandre/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/alexandre/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/alexandre/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8qngi4l8i4m5zc12r8gr5qchzckf81d9-lix-2.93.3/share`
 - nixpkgs: `/nix/store/vl17kg85iryyjyf114vkqzskn7s9d5x5-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486150
