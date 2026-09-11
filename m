From: "molitorclay" <molitorclay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fish: fix cross-compilation
Date: Fri, 11 Sep 2026 06:39:53 +0000
Message-ID: <562169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562169
X-GitHub-Login: molitorclay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixes fish 4.x cross-compilation failure caused by target-platform `pcre2` leaking into the build-platform link of the workspace's `xtask` helper binary.

**Symptom** (any cross target — original report was armv7l musl, also seen on riscv64):
```
Compiling xtask v0.0.0 (/build/source/crates/xtask)
error: linking with `.../gcc-wrapper-15.2.0/bin/cc` failed: exit status: 1
  = note: ld.bfd: skipping incompatible libpcre2-8.so when searching for -lpcre2-8
          ld.bfd: cannot find -lpcre2-8: No such file or directory
error: could not compile `xtask` (bin "xtask") due to 1 previous error
```
**Root cause:** `xtask` is a Rust binary that must run on the build platform at build time. It's part of fish's cargo workspace and transitively depends on `pcre2-sys` (via `fish_common`). Nixpkgs' cargo hook sets rustflags with the target's `-L` path from `NIX_LDFLAGS`; those flags reach the build-platform link of `xtask`, which then can't find a compatible libpcre2.

**Fix:**
- Add `buildPackages.pcre2` to `depsBuildBuild` so a build-platform `libpcre2` exists.
- Set `CARGO_TARGET_<build>_RUSTFLAGS = "-L <build-pcre2>/lib"` for the build platform.

Both changes are gated on `stdenv.buildPlatform != stdenv.hostPlatform`, so native builds are unaffected (same store path).

## Things done

- Built on platform(s):
  - [x] `x86_64-linux` (native, unchanged — cache-hit)
  - [x] `pkgsCross.riscv64.fish` from `x86_64-linux` — was broken, now builds
  - [x] `pkgsCross.armv7l-hf-multiplatform.pkgsMusl.fish` from `x86_64-linux` — the original report from #546020, now builds
  - [x] `pkgsCross.aarch64-multiplatform.fish` from `x86_64-linux` — builds
- [x] Verified the cross-compiled binary runs under `qemu-user`: `fish --version` prints correctly.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

`nixpkgs-review` did not complete on the current tip of `master` due to an unrelated eval failure in `haskell-modules/hackage-packages.nix` (`astview-0.1.4` references removed attribute `pkgs.gtksourceview`).

Fixes #546020

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562169
base-commit: 68e0fe59438ddfc507d612b6069d6d7a80664490
