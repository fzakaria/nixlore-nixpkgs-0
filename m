From: "NRGLine4Sec" <NRGLine4Sec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xxhash: install xxh32sum, xxh64sum, xxh128sum and xxh3sum aliases
Date: Mon, 23 Nov 2026 23:43:10 +0000
Message-ID: <592327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592327
X-GitHub-Login: NRGLine4Sec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes for the summary:

Since the package switched to upstream's CMake build, only `xxhsum` is installed. Upstream's Makefile `install` target also installs `xxh32sum`, `xxh64sum`, `xxh128sum` and `xxh3sum` (the last one since 0.8.3) as symlinks to `xxhsum`, plus the matching man page links.
Debian ships `xxh32sum`, `xxh64sum` and `xxh128sum` and their man pages by default (`debian/xxhash.install`, `debian/xxhash.links`). The older Makefile-based version of this package shipped them too.
`xxhsum` picks its algorithm from `argv[0]`. Called through an alias, it also restricts `--check` to that algorithm (Cyan4973/xxHash#724), so a `xxhsum -H2 "$@"` wrapper is not equivalent to `xxh128sum`.
This PR recreates the upstream symlinks in `postInstall` (with the platform executable suffix) and adds an `installCheckPhase` that compares each alias with `xxhsum -H<n>` and round-trips `--check`.
Purely additive: all existing files of the output are unchanged, 8 symlinks are added.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux (cross-compiled from x86_64-linux only, binaries run under qemu-user)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] New `installCheckPhase` passes, and fails when an alias is replaced by a plain `xxhsum` wrapper.
  - [x] `pkgsStatic.xxhash`, `pkgsCross.aarch64-multiplatform.xxhash` and `pkgsCross.mingwW64.xxhash` build. Windows aliases are `*.exe` links.
  - [x] Reverse dependency `ccache` rebuilt against the patched `xxhash`: 54/54 tests pass.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Test details
Output diff between `master` and this change (store paths normalised):
```
+ bin/xxh128sum -> xxhsum
+ bin/xxh32sum -> xxhsum
+ bin/xxh3sum -> xxhsum
+ bin/xxh64sum -> xxhsum
+ share/man/man1/xxh128sum.1.gz -> xxhsum.1.gz
+ share/man/man1/xxh32sum.1.gz -> xxhsum.1.gz
+ share/man/man1/xxh3sum.1.gz -> xxhsum.1.gz
+ share/man/man1/xxh64sum.1.gz -> xxhsum.1.gz
```
Aliases vs explicit algorithm (x86_64-linux, same results for aarch64 under qemu-user):
```
$ xxh32sum in    # 45cbb30a  in                           == xxhsum -H0
$ xxh64sum in    # b33b64a10c9879b5  in                   == xxhsum -H1
$ xxh128sum in   # 8585e9b38a1396ea21aca83cb19f2dc8  in   == xxhsum -H2
$ xxh3sum in     # XXH3_d0aec51e96bef9a0  in              == xxhsum -H3
```
Rebuild count from a local run of `nix-build ci -A eval.full` (x86_64-linux): 23532.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592327
base-commit: cfe15f14463ce9c8367c5938d756547d726bd81c
