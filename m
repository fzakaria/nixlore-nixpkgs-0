From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox: Fails to build if gcc.tune is set
Date: Sat, 23 May 2026 05:22:19 +0000
Message-ID: <523247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523247
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When building with gcc.arch and gcc.tune set to "haswell", VirtualBox fails to build with the following error:
```
/build/VirtualBox-7.2.8/out/linux.amd64/release/obj/bin2c/bin2c: size=57921 - Not 32768-57344b in size!
```
### Steps to reproduce

`nix-build -E 'let pkgs = import <nixpkgs> { localSystem = { system = "x86_64-linux"; gcc.arch = "haswell"; gcc.tune = "haswell"; }; }; in pkgs.virtualbox'`

### Expected behaviour

Builds successfully.

### Screenshots

_No response_

### Relevant log output
```console
kBuild: bin2c iPxeBiosBin - /build/VirtualBox-7.2.8/out/linux.amd64/release/obj/iPxeBiosBin/iPxeBiosBin.rom
/build/VirtualBox-7.2.8/out/linux.amd64/release/obj/bin2c/bin2c: size=57921 - Not 32768-57344b in size!
```
### Additional context

This happens because while VirtualBox sets `-march=i386` when building the iPxe rom, it does not set `-mtune`. Normally, `-mtune` would default to the same as `-march`, but since `-mtune` was previously set by the gcc wrapper, the previous value is kept. As such, gcc ends up compiling with `-march=i386 -mtune=haswell`, which generates code too large to fit in the iPxe region of the memory map.

Applying this patch fixes the build:
```diff
--- a/src/VBox/Devices/PC/ipxe/Makefile.kmk	2025-10-17 01:59:31.000000000 -0700
+++ b/src/VBox/Devices/PC/ipxe/Makefile.kmk	2026-05-20 18:22:52.131710173 -0700
@@ -125,6 +125,7 @@
 	-ffreestanding \
 	-ffunction-sections \
 	-march=i386 \
+	-mtune=i386 \
 	-fomit-frame-pointer \
 	-fstrength-reduce \
 	-falign-jumps=1 \
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.83, NixOS, 25.11 (Xantusia), 25.11.9840.a4bf06618f0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rkjnsn/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rkjnsn/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rkjnsn/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rkjnsn/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gdxrycycvhnhgg13rqmhmcfv16bbl7s0-lix-2.93.3/share`
 - channels(root): `""`
 - channels(rkjnsn): `"nixos-22.05-22.05, nixos-unstable"`
 - nixpkgs: `/var/lib/nix-channels/nixpkgs`

### Notify maintainers

@FriedrichAltheide

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523247
