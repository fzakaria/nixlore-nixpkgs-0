From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-initrd-ng: suppress spurious glibc dependency warnings
Date: Wed, 08 Apr 2026 22:02:26 +0000
Message-ID: <508087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508087
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Suppress false "Couldn't satisfy dependency" warnings for `libc.so.*` and `ld-linux-*.so.*` during initrd builds with `boot.initrd.systemd.enable`
- Remove two unused imports (`PermissionsExt`, `Command`)
- Move remaining warning output from stdout to stderr

## Problem

Every `nixos-rebuild` with systemd initrd prints warnings like:

```
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/...-glibc-2.42-51/lib/libnss_files.so.2"
initrd-linux> Warning: Couldn't satisfy dependency ld-linux-x86-64.so.2 for "/nix/store/...-glibc-2.42-51/lib/libc.so.6"
```

In Nix, glibc libraries lack rpath entries pointing to themselves, so `libc.so.6` and the dynamic linker can never be resolved through rpath alone. They are always present in the initrd through other paths (the ELF interpreter and other binaries' rpath entries).

The scripted initrd builder (`stage-1.nix` `findLibs`) already skips `ld*.so.?` for the same reason. This brings `make-initrd-ng` in line with that precedent.

## Test plan

- [x] `nixos-rebuild test` with `boot.initrd.systemd.enable = true` produces no spurious glibc warnings
- [x] `cargo check` passes with zero warnings
- [x] Verified on NixOS unstable, kernel 6.19.11, glibc 2.42

Closes #463894
Closes #282145
Closes #399281

---
GitHub: https://github.com/NixOS/nixpkgs/pull/508087
base-commit: 10c5ac804c4cb5107794a93824c86ef2eff3ca98
