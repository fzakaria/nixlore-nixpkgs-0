From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] zlib: build with cmake
Date: Fri, 04 Dec 2026 17:51:25 +0000
Message-ID: <597588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597588
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking #490999
Closes #491862
Closes #492194

zlib's handwritten configure script is famously cursed and bad. it's caused us a Lot of troubles in the past. upstream offers a cmake build, which is much better and they care about much more. *however*, we hit some problems with the fact that zlib is used very early in bootstrap (before we even build our own gcc on non-minimal-bootstrap platforms, even). it's still possible to mangle this into shape, though it requires some hackery and carving out pieces of stdenv bootstrap. in exchange, the zlib derivation itself is theoretically significantly uncursed by this change. also, this would make it really easy to switch to zlib-ng in the future, if we want that.

the rough changes made to non-zlib things here are:
- `minimal-bootstrap.libstdcxx` needed to be fixed to be able to build code that uses `std::mutex` and related functionality, which is used in `cmakeMinimal`. split out into #597636 as this might be independently useful and could perhaps be done better.
- `perl` needs to be able to build without zlib, but it's simple enough to just compile out support for `Compress::Raw::Zlib`
- `cmake` is the most involved here, because it's used in a ton of places in darwin bootstrap. the main thing we need is for it to be buildable *before* zlib, not after. it currently gets most of its zlib dependencies via meson and python. we could strip out zlib from the bootstrap python build, but that's much messier; lots of things try to use it later on in bootstrap. instead, by swapping out apple's libiconv for gnu's libiconv and dropping some of the non-critical darwin tools at this stage, we can cut that cycle and allow cmake to be built before zlib is available.
  
  my patching is hacky and could be better, but i didn't care to do that yet before opening this draft.

this isn't really in a shape where it should be considered for merging yet, even *if* we want this. the code needs to be cleaned up, it needs better commit messages, it needs *way* more testing on various platforms and cross configurations, we need to audit what this brings into stdenv bootstrap paths and whether we want that, and probably other things.

review-requesting some folks who've touched this stuff before, but feel free to ignore or whatever else. mostly just curious if this is a thing we want, tbh. im not certain this is an improvement, but we got it to work so we figured we'd make a draft pr.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (built stdenv and `zlib`)
  - [x] aarch64-linux (built stdenv and `zlib`)
  - [x] aarch64-darwin (built stdenv and `zlib`)
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597588
base-commit: 6ff38d7691af846afac42560211eac19a88ae251
