From: "nappairam" <nappairam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: fix darwin-cross-build.patch for glibc 2.44
Date: Tue, 27 Oct 2026 12:15:28 +0000
Message-ID: <579637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579637
X-GitHub-Login: nappairam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The glibc 2.44 backports pull in upstream commit 25c42d04c45f ("Makefile: Order the top-level stamp files before the subdirectory fan-out", f34027b27fef on `release/2.44/master`), which adds this rule to the top-level `Makefile`:
```make
$(foreach t,$(+elf_last_subdir_targets),$(eval \
  $(addsuffix /$(t),$(subdirs)): \
    $(foreach o,$(object-suffixes-for-libc),$(common-objpfx)stamp$(o))))
```
`darwin-cross-build.patch` renames the `.oS` stamps to `.o_S` in `Makerules`, but not here. So when glibc is cross-built on Darwin, `<dir>/subdir_lib` depends on `stamp.oS`, which nothing creates:
```
make[1]: *** No rule to make target '.../build/stamp.oS', needed by 'csu/subdir_lib'.  Stop.
```
On the default case-insensitive APFS store volume, make can resolve `stamp.oS` to `stamp.os` if that file was already written, so the build passes or fails depending on job scheduling. We hit this in a weekly CI job that cross-builds from `macos-latest`: the same `glibc-nolibgcc` derivation passed one week and failed the next.

This applies the same `$(subst .oS,.o_S,...)` rename to the new rule.

Only glibc built on Darwin applies this patch. `glibc` on x86_64-linux and aarch64-linux and `pkgsCross.aarch64-multiplatform.glibc` on x86_64-linux evaluate to the same derivations as before. release-26.05 is still on glibc 2.42 without this rule, so no backport is needed.

Testing on aarch64-darwin:

- For a deterministic result, ran `unpackPhase patchPhase configurePhase buildPhase` of the `pkgsCross.aarch64-multiplatform` `glibc-nolibgcc` derivation via `nix-shell --pure` inside a case-sensitive APFS disk image, where `stamp.oS` can never match `stamp.os`. Before this change it fails with the error above, after it builds.
- `nix build -f . pkgsCross.aarch64-multiplatform.glibc pkgsCross.gnu64.glibc` (full chain: `glibc-nolibgcc`, `libgcc`, `glibc`) on the regular store builds. The first x86_64 attempt failed in `installPhase` with `install: cannot change permissions of '.../lib/libc.so.6.new'`, which is a separate race in glibc 2.44's parallel `make install` (the top level and `manual/` both install `libc.so.6` at once) and not related to the stamps. A rebuild passed.

cc @Mic92 (last updated this patch for 2.42) @ma27 @connorbaker

AI disclosure: I used Claude Code (Claude Opus 5.5) to investigate the failure, write the patch hunk and draft this description. I reviewed the change and the test results.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579637
base-commit: 933b243767c0c3b2bd786195b1e6dc796d5b1a72
