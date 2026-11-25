From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openfoam-unwrapped: mark broken on darwin
Date: Wed, 25 Nov 2026 14:35:09 +0000
Message-ID: <593099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593099
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

openfoam has been in nixpkgs since May (version 2512) and was added with `platforms = lib.platforms.all`. It has never built on darwin since then. Hydra shows failures for aarch64-darwin on Oct 17, Nov 7, Nov 15 and Nov 23.

**Cause:** On macOS, `/nix` is on a case-insensitive APFS volume. As a result, OpenFOAM's `lnInclude/string.H` shadows the system header `<string.h>`, and libc++ aborts with:

`<cstring> tried including <string.h> but didn't find libc++'s <string.h>`

This cannot be fixed inside the build sandbox; a patch does not help here.

**Change:** `meta.broken = stdenv.hostPlatform.isDarwin`, with a comment on the cause. `meta.platforms` stays unchanged.

## Impact

- Linux: no change, no rebuilds.
- No other package in nixpkgs depends on openfoam.

## Checked

- aarch64-darwin: `openfoam` and `openfoam-unwrapped` are now rejected as broken by default and evaluate with `allowBroken`.
- x86_64-linux: `openfoam` and `openfoam-unwrapped` evaluate as before.

Found during the darwin review of #591727 (c-blosc2 update). The failure is unrelated to it and also occurs on master.

ZHF: #584347
cc @Zirconium419122

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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

AI disclosure: AI assistance was used in investigating and creating this fix. The bug analysis, the changes and the test results were reviewed.

This description was written by me in German and machine-translated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/593099
base-commit: 40620cafbc1c9408164918748a3ada825e8f11a8
