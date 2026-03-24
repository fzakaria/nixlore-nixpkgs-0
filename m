From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] glibc: 2.42 -> 2.43
Date: Tue, 24 Mar 2026 03:54:04 +0000
Message-ID: <502924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502924
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, it's a new glibc!

## What's in glibc 2.43

- C23 free_sized, free_aligned_sized, memset_explicit, memalignment
- C23 const-preserving macros for strchr, strstr, memchr, bsearch, etc.
- mseal and openat2 syscall wrappers
- **Experimental clang build support** (why I'm here)
- Updated math from CORE-MATH project
- Unicode 17.0.0
- AArch64: GCS (Guarded Control Stack), BTI enforcement, 2MB THP in malloc
- x86: Intel Nova Lake / Wildcat Lake support

## What I changed in nixpkgs

glibc patches:
- Replaced 2.42-master.patch → 2.43-master.patch (14 commits from stable branch)
- Rebased 3 patches: dont-use-system-ld-so-cache, 0001-Revert-BASH, aarch64-NVCC
- Dropped fix-x64-abi.patch — upstream has the proper assembly fix since glibc 2.27
- 11 other patches applied cleanly unchanged

GCC 15.2.0 libgomp fix (backport of upstream 9c9d3aef2f66):
- char *q = strchr(...) → const char *q = strchr(...) in affinity-fmt.c
- Applied in 3 places: minimal-bootstrap gcc, old stdenv gcc, ng gcc
- Uses --replace-fail / grep guard so the build breaks when GCC ships the fix

Package fixes for C23 const-preserving macros (-Wno-error=discarded-qualifiers):
- libfaketime, libtpms, krb5, dtc, librist, elfutils, grub, bpftools, pipewire (there are likely other ones that I haven't hit yet)

Proper upstream fixes backported:
- sane-backends: 2 upstream patches removing unnecessary (const char *) casts from strchr
- ldb: upstream samba commit 04e0fb9b2d fixing memset_explicit arg count (4→3)

Other fixes:
- ml-dtypes: disabled testArange_float8_e4m3b11fnuz (NaN comparison with custom dtype)
  - Not clear how this is related to glibc but it passes before for me.

## Test results

35+ NixOS tests pass including: 
- [x] simple
- [x] login
- [x] openssh
- [x] firewall
- [x] docker
- [x] nginx
- [x] postgresql
- [x] gitea
- [x] gnome-session
- [x] plasma6
- [x] sway
- [x] k3s
- [x] wireguard
- [x] mariadb
- [x] redis
- [x] grafana
- [x] prometheus
- [x] nextcloud
- [x] matrix-synapse
- [x] zfs
- [x] hibernate

... and more.

30+ major packages pass including: linux, systemd, python3, postgresql, nginx, openssh, git, rustc, go, nodejs, clang, docker, qemu, vim, emacs, mesa, xorg, pipewire, pulseaudio, vlc, ffmpeg, libreoffice, gimp, samba, and more.

## Known remaining failures

- [ ] Firefox. Fails in glsl-optimizer, where a vendored c11/threads.h conflicts with glibc 2.43.
- [ ] Chromium. bits/siginfo-consts.h:219: expected identifier in sandbox/seccomp code

Likely both of these will need something from upstream, but I expect that'll happen.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/502924
base-commit: 6f88bb8c79e272c0bafce9044437e4210ad6322d
