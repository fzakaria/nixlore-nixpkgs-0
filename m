From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ponyc: 0.64.0 -> 0.67.0
Date: Sun, 12 Jul 2026 01:04:34 +0000
Message-ID: <540920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540920
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# ponyc: 0.64.0 -> 0.67.0

Upstream changes have required us to patch ponyc and change the way the build system operates.  The build system, the linker escape hatch, and a new embedded clang compiler has required the changes below:

## Removal of the ability to use an external linker.

Historically, ponyc required end users to have a linker installed and called it to link the generated object files to create our executables. In NixOS, that meant that ponyc would (transparently) call the nix wrappers which dealt with all of the /nix/store paths and correct selection of dynamic linker.

Many of the "odd" issues that end-users had were related to linking which was mainly out of our (pony maintainers) control.  This was a primary driver to embed a linker directly into ponyc.

ponyc has had an embedded linker for a while, but the maintainers left an "escape hatch" for integrators like us which allowed use to override the internal linker and use an external linker.  This bought us time.

This escape hatch has now been removed.

This left us with two main options:

1. Patch ponyc to put the escape hatch back, and use wrapProgram to use it in a way that's transparent to the user.
2. Patch ponyc to read the build environmental variables and assemble the link flags itself.

Then…

## Migration from make to cmake build system.

The migration to cmake made implementing option 1 too complex.  The new cmake build system calls the newly built ponyc binaries directly as a part of tooling builds and test suites which denies us the opportunity to leverage wrapProgram.

So we opted for Option 2, which is arguably simpler, plus as a ponyc maintainer who has done work on that area of the compiler before, I was struggling more with understanding how the nix build system worked more than the compiler itself.

## The Three Issues and How We Addressed Them:

### genexe.cc

1. Finding the Dynamic Linker
2. Finding libraries used during the ponyc / tooling / testing *build* and end-user usage

### gencshim.cc

3. Finding header files specified used in user c-shims.

## Detail

### Finding the Dynamic Linker

Whichever is found first:

1. PONY_DYNAMIC_LINKER environmental variable
2. PONY_NIX_DYNAMIC_LINKER which is defined by reading `$NIX_CC/nix-support/dynamic-linker` at ponyc build time.
3. The contents of `$NIX_CC/nix-support/dynamic-linker` at user's runtime (if in a dev shell).

### Finding the libraries used during ponyc / tooling / testing *build* and end-user usage

The sum of the following:

1. PONY_NIX_LINK_LIBDIRS - In the preConfigure phase we identify the locations of the dependent libraries and they get passed in via this -D define.  Note - These are **INTERNED** in ponyc(!)
2. Any directories added to PONY_LINK_LIBDIRS (unused during build)
3. Read NIX_LDFLAGS and NIX_LDFLAGS_BEFORE, parsing out the -L and -rpath flags and appending the correct arguments.
4. The contents of `$NIX_CC/nix-support/orig-libc` and `cc-ldflags`.

The interned paths:
```shell
[nix-shell:~/.cache/nixpkgs-review/pr-540920-4]$ strings /nix/store/w0g843snf2wfwzf35868wrfgs3xkzb5g-ponyc-0.67.0/bin/ponyc | grep nix/store
/nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/ld-linux-x86-64.so.2
/nix/store/b2swxfi8srrbsafvh9iyyhd26mz9giwf-zlib-1.3.2/lib:/nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib:/nix/store/8lahnh9pn3lrrnhax5nk7ibvjcbjmnkm-gcc-15.2.0-lib/lib 
/nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib:/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0:/nix/store/8lahnh9pn3lrrnhax5nk7ibvjcbjmnkm-gcc-15.2.0-lib/lib:/nix/store/n2r7cb0l9w9wx02k2hpwgzzp5vmb216a-pcre2-10.46/lib:/nix/store/1p2gjq4x396yj65rig8fyzhrdza0psd6-openssl-3.6.3/lib
/nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/ld-linux-x86-64.so.2
/nix/store/9bpdf8r3rlrffl5y5188xd8mb879vpb8-glibc-2.42-67-dev/include:/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include:/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include-fixed
```
### Finding header files specified used in user c-shims.

This work is in gencshim.cc which essentially follows the same logic as the library locating work above, but with include directories:

1. PONY_NIX_INCLUDE_DIRS **INTERNED** at ponyc compile-time
2. PONY_INCLUDE_DIRS environmental variable for user use (not used during build)
3. NIX_CFLAGS_COMPILE parsed for -I/-isystem/-idirafter/-iquote and pushed onto the embedded clang args list
4. The contents of `$NIX_CC/nix-support/libc-cflags`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540920`
Commit: `eb5eb1919691f0a8ddc2251f1292961d50693c1a`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pony-corral
- ponyc

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540920`
Commit: `eb5eb1919691f0a8ddc2251f1292961d50693c1a`

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- pony-corral
- ponyc

Assisted-By: Opus 4.8

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540920
base-commit: 60159a3b998dd76a48b78a415aea90d7ce41cd18
