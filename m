From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Cross-compilation support for SuperH (sh4)
Date: Tue, 14 Apr 2026 19:29:57 +0000
Message-ID: <510065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510065
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add cross-compilation support for the SH4 (SuperH) architecture, following the same pattern as m68k (#131310) and s390 (#131317).

SH4 is a 32-bit little-endian RISC architecture by Renesas/Hitachi with mature GCC, glibc, and Linux kernel support. It is used in embedded/industrial systems and has an active community around [J-Core](https://j-core.org/) (open-source SuperH implementation).

### Changes

Commit 1 (`lib/systems, release-cross: add SH4 cross-compilation target`): Add `sh4` CPU type, `isSh4` predicate, `"sh4-linux"` system double, cross-compilation example, `linuxArch` mapping to `"sh"`, and entries in tests and release-cross.

Commit 2 (`gcc, libgcc: fix cross-compilation for SH4`):
- Pass `--with-multilib-list=` (empty) for SH4 targets when multilib is disabled. SH's GCC backend creates multilib subdirectories (e.g. `!m4`) even with `--disable-multilib`, causing `libgcc_s.so` to be installed in the wrong location. Scoped to SH4 only to avoid rebuilds on other platforms. Ref: [GCC install docs](https://gcc.gnu.org/install/configure.html) (`--with-multilib-list`), [GCC bug #121998](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=121998).
- Generate `sysroot-suffix.h` for SH4 in the standalone libgcc builder. SH targets include `sysroot-suffix.h` from `tm.h`, generated from `MULTILIB_OSDIRNAMES` by `t-sysroot-suffix`. The builder already handled this for m68k; this extends it to SH4.

### Test results

Cross-compiled with `nix build '.#pkgsCross.sh4.hello'` and verified with `qemu-sh4`. Tested 36 packages total:

| Package | Build | Run (QEMU) |
|---|---|---|
| hello | :white_check_mark: | :white_check_mark: |
| coreutils | :white_check_mark: | :white_check_mark: |
| busybox | :white_check_mark: | :white_check_mark: |
| bash | :white_check_mark: | :white_check_mark: |
| zlib | :white_check_mark: | — |
| file | :white_check_mark: | :white_check_mark: |
| lua | :white_check_mark: | :white_check_mark: |
| perl | :white_check_mark: | :white_check_mark: |
| gawk | :white_check_mark: | :white_check_mark: |
| tcl | :white_check_mark: | :white_check_mark: |
| nasm | :white_check_mark: | :white_check_mark: |
| gnumake | :white_check_mark: | :white_check_mark: |
| binutils | :white_check_mark: | :white_check_mark: |
| grep | :white_check_mark: | :white_check_mark: |
| findutils | :white_check_mark: | :white_check_mark: |
| diffutils | :white_check_mark: | :white_check_mark: |
| patch | :white_check_mark: | :white_check_mark: |
| xz | :white_check_mark: | :white_check_mark: |
| bzip2 | :white_check_mark: | :white_check_mark: |
| tar | :white_check_mark: | :white_check_mark: |
| nano | :white_check_mark: | :white_check_mark: |
| less | :white_check_mark: | :white_check_mark: |
| which | :white_check_mark: | :white_check_mark: |
| gnused | :white_check_mark: | :white_check_mark: |
| sqlite | :white_check_mark: | :white_check_mark: |
| jq | :white_check_mark: | :white_check_mark: |
| screen | :white_check_mark: | :white_check_mark: |
| gzip | :white_check_mark: | :x: (QEMU syscall issue) |
| openssl | :x: (missing `-latomic`) | — |
| curl | :x: (openssl dep) | — |
| git | :x: (openssl dep) | — |
| openssh | :x: (openssl dep) | — |
| tmux | :x: (openssl dep chain) | — |
| tinycc | :x: (missing `dynamic-linker`) | — |
| python3 | :x: (GCC ICE / openssl) | — |
| strace | :x: (libunwind platforms) | — |

27/36 packages built, 26 ran successfully under QEMU. Known remaining issues (pre-existing, not introduced by this PR):
1. openssl needs `-latomic` for 64-bit atomics on 32-bit SH4 (same issue on other 32-bit targets)
2. tinycc needs `dynamic-linker` configured in bintools-wrapper for SH4
3. python3Minimal hits a GCC ICE in the SH4 `soft_gusa` atomic backend
4. strace needs libunwind to add SH4 to `meta.platforms`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510065
base-commit: 5e369d7e514fee0414a1dac9a14c17b9798b2ebe
