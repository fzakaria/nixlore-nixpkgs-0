From: "sovereignintegritysystems" <sovereignintegritysystems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-install: fix mount: command not found on foreign-distro hosts
Date: Sun, 21 Jun 2026 05:07:14 +0000
Message-ID: <533826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533826
X-GitHub-Login: sovereignintegritysystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

When `nixos-install` is run from a non-NixOS host (Fedora, Ubuntu, Arch — any
distro with upstream or Determinate Nix installed), it exits non-zero with:
```
bash: line 10: mount: command not found
```
The script aborts, but the installation has often already succeeded. Users
who see this abandon the install or re-run it unnecessarily.

## Root cause

`nixos-install` adds `util-linux` to its own PATH (line 7 of the generated
script). The bootloader-installation step then spawns
`nixos-enter --root "$mountPoint"`, which invokes `bash --login`. The `--login`
flag sources the target system's `/etc/profile`, resetting PATH to the NixOS
profile paths — which include `/run/wrappers/bin` first.

On NixOS, `/run/wrappers/bin/mount` is a suid wrapper created by `wrappers.service`
at first boot. That service has not run during installation, so the path does not
exist inside the chroot. The `mount --rbind` call in the heredoc fails
immediately, `set -e` exits the heredoc, and `nixos-enter` propagates the
non-zero exit to `nixos-install`.

This does not reproduce on NixOS live ISOs because `wrappers.service` has already
run on the live system, so `/run/wrappers/bin/mount` exists in the host's
`/run`, which `nixos-enter` bind-mounts into the chroot.

## Fix

Resolve `mount` and `umount` to absolute paths from `nixos-install`'s own PATH
before entering the chroot. Export them as environment variables. The heredoc is
already single-quoted (`<<'EOF'`), so `$mountBin` and `$umountBin` are literal
text inside it; the inner `bash` inherits the env and expands them. Absolute Nix
store paths survive the `--login` PATH reset and are accessible inside the chroot
because `nixos-enter` bind-mounts the Nix store.

No behaviour change on native NixOS installs: `command -v mount` resolves to the
suid wrapper (which exists on a live system), and the heredoc behaves identically.

## Testing

Reproduced and fixed on Fedora 44 with Determinate Nix 2.x, installing NixOS
25.05 onto a LUKS2+btrfs target with pre-partitioned subvolumes at `/mnt`.
Without the fix: `nixos-install` exits 1 with the mount error printed.
With the fix: installation completes and the system boots normally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533826
base-commit: 8fc0932aaa52701d7a2c16df9e3e21ada6d28385
