From: "amusingimpala75" <amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libtommath: expose mp_set_double on darwin
Date: Fri, 19 Jun 2026 21:11:11 +0000
Message-ID: <533430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533430
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to fix the ladybird browser build on Darwin, and the last remaining issue prior to making a PR for that is fixing an issue it has with `libtommath`. When compiling ladybird, it fails to build since it cannot find the symbol `mp_set_double`, which is declared in `mp_set_double.c`. The declaration is macro-define guarded behind `__STDC_IEC_559__` or `__GCC_IEC_559` (only on the published source; the GitHub source provides a macro `HAS_MP_SET_DOUBLE`), neither of which are defined by Clang on Darwin despite (AFAIU) clang on Darwin using IEEE 754 floats. The version of `libtommath` from `vcpkg` that Ladybird uses patches the macro define to allow it to work in that case, and so manually applying a patch to remove the macro guard on Darwin allows it to compile the symbol and produces a functioning ladybird binary when ladybird is built with this patched libtommath (plus a few unrelated patches I will PR soon).

It is also possible to achieve the same by defining `__STDC_IEC_559__`, but that feels worse IMO. Additionally, it is possible that we should just keep this isolated to the Ladybird derivation like we do with the patch for skia, in which case I can close this and leave this for the ladybird darwin fix PR.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533430
base-commit: fb936c919bedb7dab2c37cbae6f972d3ac0aa0f5
