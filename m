From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] minimal-bootstrap: Cross-compile to any *-linux platform
Date: Wed, 25 Feb 2026 18:18:46 +0000
Message-ID: <494106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494106
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should allow bootstrapping any linux stdenv with cross-compilation, rooted in an x86_64-linux minimal bootstrap.

I would appreciate testing this on riscv64-linux especially. IIRC `riscv64-linux` can have libgcc installed into per-multilib directories, and I'm concerned this might not play nice with my gcc wrapper script.

This is also a necessary stepping stone toward aarch64-linux-native bootstrap. Unlike with x86, gcc will break if the target config specification does not match the actual libc.

Notable changes:
- Refactored minimal-bootstrap; it is now split into three parts:
  * build->build->build packages
  * build->build->host packages
  * build->host->host packages
- The GCC in minimal-bootstrap is split à la gccNgPackages, to save some build time.
- bootstrap-tools stuff is dropped from `pkgs/stdenv/linux`

Fixes:
- Binutils is upgraded to 2.46 to fix [a bug](https://sourceware.org/bugzilla/show_bug.cgi?id=32991) that caused mis-linkage/mis-compilation of musl crt on i686-linux.
- Elfutils gets a patch to support `SHT_AARCH64_ATTRIBUTES`
- GCC is patched on i686-unknown-linux-musl such that libssp uses ssp_nonshared.a from musl, as Alpine does.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] i686-linux
  - [ ] aarch64-linux
  - [ ] riscv64-linux - ???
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/494106
base-commit: 62bd5ff52696863f4b865a8f102c818dcc08d1ed
