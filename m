From: "zhiying-326" <zhiying-326@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/iso-image: "Failed unmounting /iso" on live ISO shutdown/reboot
Date: Wed, 02 Dec 2026 12:29:45 +0000
Message-ID: <596583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596583
X-GitHub-Login: zhiying-326
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Booting the NixOS minimal installer ISO and simply rebooting (without installing anything) logs an unmount failure for `/iso` during shutdown:

```
Unmounting /iso...
Unmounting /nix/.ro-store...
Unmounting /nix/.rw-store...
...
[FAILED] Failed unmounting /iso.
[  OK  ] Unmounted /nix/.ro-store.
[  OK  ] Unmounted /nix/.rw-store.
...
```

The reboot still succeeds and there is no data risk (the live medium is read-only), but the `[FAILED]` line is user-visible on every reboot/shutdown of the installer, looks alarming, and is not present on other live distros (e.g. Arch's archiso, see below). Filing as a UX/log-noise issue rather than a functional bug.

## Reproducer

1. Boot `nixos-minimal-26.05.14979.94c3211b0ee8-x86_64-linux.iso` (I used QEMU/KVM; it is not specific to virtualization).
2. Log in on the console; no installation is needed.
3. `sudo reboot` (or `poweroff`).
4. Watch the shutdown log.

The same message appears after running the installer and rebooting from the live environment, since the reboot still goes through the live system's shutdown.

## Analysis

The live ISO mounts (`nixos/modules/installer/cd-dvd/iso-image.nix`, `isoFileSystems`):

- `/iso` — iso9660 from the boot medium
- `/nix/.ro-store` — squashfs, loop-mounted from `/sysroot/iso/nix-store.squashfs`
- `/nix/.rw-store` — tmpfs
- `/nix/store` — overlayfs (lower `.ro-store`, upper `.rw-store`)

On shutdown, systemd-shutdown's generic unmount pass does not know that `/nix/.ro-store` is backed by a file on `/iso`. It attempts to unmount `/iso` while the squashfs is still mounted / its loop device is attached, gets `EBUSY`, logs `[FAILED] Failed unmounting /iso`, then successfully unmounts `/nix/.ro-store` afterwards but does not retry `/iso`. The kernel then reboots normally.

## Suggested direction

Teach the live ISO how to tear down its own mounts in order (overlay → `/nix/.ro-store` → `/iso`, detaching the loop device), or some equivalent systemd mount ordering / lazy-unmount fallback.

For reference, archiso ships a dedicated `archiso_shutdown` initcpio hook which moves the archiso mounts out of the old root, unmounts the oldroot contents, detaches the squashfs loop devices, and unmounts the boot mount last:

- https://gitlab.archlinux.org/archlinux/mkinitcpio/mkinitcpio-archiso/-/commit/01f98d881f78d8c92065ab646572a7824f3b9ae9
- https://git.parabola.nu/packages/parabolaiso.git/tree/archiso/initcpio/install/archiso_shutdown?id=41d05a9c6ab3818596cdf3e745901b4f19a0f164

A smaller NixOS-side fix (e.g. shutdown ordering for these mount units, or retrying/lazy-unmounting `/iso` after `.ro-store` is gone) would be enough to make the live ISO shut down quietly.

I could not find an existing issue for this exact message; apologies if it is a duplicate. I reproduced it on the 26.05 minimal ISO, and the `isoFileSystems` layout is unchanged on current master.

Happy to test any proposed patch (I have reproducible QEMU setups for both BIOS and UEFI boot).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596583
