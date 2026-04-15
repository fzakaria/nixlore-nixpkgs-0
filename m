From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/etc: inline small regular files into the etc-overlay metadata image
Date: Wed, 15 Apr 2026 15:21:54 +0000
Message-ID: <510323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510323
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `system.etc.overlay.enable`, regular `/etc` entries that have an explicit `mode` are currently written to the metadata erofs image as stubs that redirect to a separate basedir data-only lower layer.
Every `open()` of such a file makes overlayfs open two real files (the metadata stub and the basedir target).

`composefs-dump` supports embedding file content directly via the `CONTENT` field (mkcomposefs hard limit `LCFS_INLINE_CONTENT_MAX = 5000` bytes).
This PR uses it for files up to 4096 bytes so they are served straight from the erofs image with a single underlying open.
Files above the threshold keep the existing basedir redirect.

Basedir entries that are provably inlineable are filtered at eval time (text-backed entries with `stringLength text <= 4096`), so changing a small `/etc` file no longer rebuilds `etc-lowerdir`.
Other entries are filtered at build time using the same size check as the dump generator.

On a minimal config the basedir becomes empty and an `open+read+close` of for instance `/etc/sudoers` drops from ~46k to ~12k kernel instructions (-73%).
The metadata image size is unchanged (the inlined content fits in erofs block slack).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/510323
base-commit: 78011ee1304137d0bd05c23b01a62a7e20ae88cc
