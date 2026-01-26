From: "hideyosh1" <hideyosh1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] wine: 10.0->11.0 and wine-staging: 10.20->11.1
Date: Mon, 26 Jan 2026 20:47:46 +0000
Message-ID: <484145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484145
X-GitHub-Login: hideyosh1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated the wine package sources, they build okay but i'm not sure what to do with this tidbit:

"The new WoW64 mode that was first introduced as experimental feature in
Wine 9.0 is considered fully supported, and essentially has feature parity
with the old WoW64 mode.

16-bit applications are supported in the new WoW64 mode.

It is possible to force an old WoW64 installation to run in new WoW64 mode
by setting the variable WINEARCH=wow64. This requires the prefix to have
been created as 64-bit (the default).

Pure 32-bit prefixes created with WINEARCH=win32 are deprecated, and are
not supported in new WoW64 mode.

The wine64 loader binary is removed, in favor of a single wine loader
that selects the correct mode based on the binary being executed. For
binaries that have both 32-bit and 64-bit versions installed, it defaults
to 64-bit. The 32-bit version can then be launched with an explicit path,
e.g. wine c:\\windows\\syswow64\\notepad.exe."

does this mean that we can get rid of wine64 and wine packages in favor of just wow64packages and wowpackages? 

closes https://github.com/NixOS/nixpkgs/issues/480828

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/484145
base-commit: 645aeb7d19eb22fcb528a6bb1173991f1691da31
