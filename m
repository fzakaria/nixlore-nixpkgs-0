From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spidermonkey_140: Add patch to support powerpc64-*-gnuabielfv* triplet format
Date: Mon, 17 Nov 2025 13:29:31 +0000
Message-ID: <462576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462576
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes issues like this:
```
spidermonkey> checking for rust target triplet... 
spidermonkey> ERROR: Don't know how to translate powerpc64-unknown-linux-gnuabielfv1 for rustc
```
…observed by building:

- `pkgsCross.ppc64-elfv1.spidermonkey_140`
- `pkgsCross.ppc64-elfv2.spidermonkey_140`
- `spidermonkey_140` on powerpc64-linux w/ glibc

We use triplets ending in `-gnuabielfv*` to specify the ELF ABI version that should be used for the target. `rustc` has different names for both targets (ELFv1 is just `gnu`, ELFv2 is `gnuelfv2`).

This adds a branch in SpiderMonkey's (or Firefox's I guess) C triplet -> `rustc` triplet translation code so it can determine that the supplied `rustc` in fact supports the target.

Opened issue about this upstream, with the patch attached: https://bugzilla.mozilla.org/show_bug.cgi?id=2093443
```
puna@Yubel ~> file /nix/store/byz9ax7ssqrbxah5wwczkl2751529kyi-spidermonkey-140.17.0/bin/js140
/nix/store/byz9ax7ssqrbxah5wwczkl2751529kyi-spidermonkey-140.17.0/bin/js140: ELF 64-bit MSB pie executable, 64-bit PowerPC or cisco 7500, Power ELF V1 ABI, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/brm6psrd3b9kgixqnwlff7pirdprzdz3-glibc-2.44-57/lib/ld64.so.1, BuildID[sha1]=4fb697de964de79b6817aae963ba53a8571e9447, for GNU/Linux 3.10.0, not stripped
puna@Yubel ~> /nix/store/byz9ax7ssqrbxah5wwczkl2751529kyi-spidermonkey-140.17.0/bin/js140
js> os.system("uname -a")
Linux Yubel 7.3.3+deb14-powerpc64 #1 SMP PREEMPT Debian 7.3.3-1 (2026-11-07) ppc64 GNU/Linux
0
js> console.log([] == ![])
true
js> 
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] powerpc64-linux
    - ELFv1: native, cross
    - ELFv2: cross
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

(predates the AI policy, but I assure you that I don't use LLMs)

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/462576
base-commit: efc43adc8278a5e889732b43c467d1d6f8d9eade
