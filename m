From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bintools-wrapper: pack relative ELF relocations
Date: Mon, 28 Sep 2026 12:13:48 +0000
Message-ID: <567850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567850
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linker option -z pack-relativ-relocs makes the linker generate a more compact format for relative relocations in position-independent executables as well as shared libraries.
Enabling it should reduce binary size, especially for packages that need a lot of relocations.

TODO:
- Should this need a new explicit disable flag, like `hardeningDisable` and friends?
- Binutils supports the flag on x86_64 and i386. I'm not sure about what lld supports, I'm guessing it supports ARM as well as it mentions Android in the documentation for `--pack-dyn-relocs`
- Any reason not to add this globally?

References:
- Arch RFC to enable `pack-relative-relocs`: https://rfc.archlinux.page/0023-pack-relative-relocs/
- Fedora enabling packed relative relocations by default: https://src.fedoraproject.org/rpms/redhat-rpm-config/c/5fca01a
- binutils ld options reference on `pack-relative-relocs`: https://sourceware.org/binutils/docs/ld/Options.html
- Blog post by MaskRay (one of the involved developers) on `pack-relative-relocs`: https://maskray.me/blog/relative-relocations-and-relr
- Blog post by Glandium on the origins of relative relocations in Firefox: https://glandium.org/blog/?p=4297
- Linux kernel adding RELR relocations for arm64: https://lore.kernel.org/all/20190801011842.199786-1-pcc@google.com/
- Binutils 2.38 release announcing support for `-z pack-relative-relocs`: https://lwn.net/Articles/884264/
- ld.lld 7.0.0 release notes, announcing support for [SHT_RELR sections](https://reviews.llvm.org/D48247) and `--pack-dyn-relocs=relr` (format behind `-z pack-relative-relocs`): https://releases.llvm.org/7.0.0/tools/lld/docs/ReleaseNotes.html#elf-improvements
- ld.lld 15.0.0 release notes, announcing support for the `-z pack-relative-relocs` flag: https://releases.llvm.org/15.0.0/tools/lld/docs/ReleaseNotes.html#elf-improvements
- [ELF Format Version 4.3 Draft Specification](https://gabi.xinuos.com/) describing RELR/the relative relocation table: https://gabi.xinuos.com/elf/06-reloc.html#relative-relocation-table

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567850
base-commit: 2d140d8c701ea8bff5b028647bac2b5fc4c0ded3
