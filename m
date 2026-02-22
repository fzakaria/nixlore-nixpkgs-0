From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] lib.systems: Internally translate -gnuabielfv<1,2> to -gnu + gcc.abi
Date: Sun, 22 Feb 2026 18:28:00 +0000
Message-ID: <493090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493090
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While GCC supports the powerpc64-unknown-linux-gnuabielfv1 & powerpc64-unknown-linux-gnuabielfv2 triplets, Clang does not.
So using these triplets while configuring compilers and other tools that build upon them leads to issues and hacks.

Instead, set the name that should be used for -gnuabielfv<1,2> to just -gnu, with an annotation of the actual ABI for
GCC / the cc-wrapper. This still allows isAbiElfv<1,2> inspections to work without resulting in triplets that are
unknown to Clang & rustc.

---

I don't know if this is a *good* idea, I feel like it kinda just replaces hacks in one location with hacks in another… But it fixes some things ig… I don't feel like merging this as-is is fine without someone with a better understanding of & opinion on the `lib.systems` stuff having a look. Turning to draft once pings go out.

- `powerpc64-unknown-linux-gnu` triplet is still rejected by `lib.systems.parse.abis.gnu.assertions` - we want the user to be precise about which ABI they want. Maybe abit confusing cus the used triplet will be shown as `powerpc64-unknown-linux-gnu`, but passing that in will trigger an assertion failure.
- Change in `lib/systems/examples.nix` is because while passing those triplets as a string in `crossSystem` gets them parsed as expected, using `pkgsCross.ppc64-elfv<1,2>` just used the triplet as-is without any parsing of the components. Which lead to neither of the `isAbiElfv<1,2>` inspections working, amongst other issues.
- Untested natively on hardware, but cross doesn't seem to be going catastrophically wrong at least, and `file` of cross results reports the expected ABI version.
- Examples of issues / hacks that were necessitated by these triplets being given to compilers:
  - https://github.com/NixOS/nixpkgs/pull/297425
  - https://github.com/NixOS/nixpkgs/pull/451087
  - https://github.com/NixOS/nixpkgs/issues/473862
  - https://github.com/NixOS/nixpkgs/issues/490944
  - #546264
- Fixes `pkgsCross.ppc64-elfv<1,2>.capnproto`, and anything else cross that uses `clangStdenv`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/493090
base-commit: 790ad77b589837947ab855ffd1b138b3c73f24f1
