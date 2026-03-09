From: "Shiven0504" <Shiven0504@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: set kexec-path meson option
Date: Mon, 09 Mar 2026 08:46:40 +0000
Message-ID: <498170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498170
X-GitHub-Login: Shiven0504
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Set the `kexec-path` meson option when building systemd with kexec support, pointing it to the `kexec-tools` package binary

## Context
Since systemd/systemd@c3f32b9, meson no longer probes `$PATH` with `find_program()` to locate binaries like `kexec`. Instead it hardcodes `/usr/bin/kexec` unless `-Dkexec-path` is explicitly set. Previously the build would pick up the correct path from `nativeBuildInputs`, but now it needs to be set through the meson option — as the commit itself notes: "on Nix the paths will be totally different and need to be set through the option anyway."

kexec has probably only ever worked on NixOS because of the fallback codepath in `shutdown.c` that reboots via `RB_KEXEC` when the kexec binary isn't found. This also explains why `nixosTests.kexec` passes — the test loads a kernel beforehand, and the actual reboot goes through the fallback path.

This follows the same pattern already used for `kmod-path`, `loadkeys-path`, `setfont-path`, etc.

## Test plan
- [ ] Build the systemd package with this change
- [ ] Verify `systemctl kexec` works without falling back to `reboot(RB_KEXEC)`

Fixes #498149

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498170
base-commit: 7e22215b7e12c8b7382dd850ece234f94cce2e2a
