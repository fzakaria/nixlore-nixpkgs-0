From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pillow-jpls: fix tests with Pillow 13
Date: Sat, 21 Nov 2026 20:53:27 +0000
Message-ID: <591467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591467
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Fixes two failing test cases of pillow-jpls with Pillow 13.

The two affected parametrizations of `test_encode_with_spiff_header` use uint16 arrays with the mode `I;16`. Pillow 13 refuses an explicitly specified mode in `Image.fromarray()` for this data type and therefore raises a `ValueError`.

The plugin itself is not affected; the error is exclusively in the test code.

The test code is therefore adjusted in `postPatch` so that Pillow can derive the mode from the array itself for `I;16`. For all other modes (L, RGB, LAB, CMYK and YCbCr), the explicit mode is kept.

The change is deliberately limited to `I;16`: a previous attempt to remove the mode argument in general led to failures for LAB, CMYK and YCbCr.

No tests are disabled. Instead, the test code is adjusted so that the original test coverage is preserved.

Related to ZHF: #584347

## Test results

```
x86_64-linux    python313Packages.pillow-jpls            30 passed, 1 skipped
x86_64-linux    python314Packages.pillow-jpls            30 passed, 1 skipped
aarch64-darwin  python313Packages.pillow-jpls            30 passed, 1 skipped
aarch64-darwin  python314Packages.pillow-jpls            30 passed, 1 skipped
```

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/591467
base-commit: 7e3aa032bc273f31294d91f740b4cca4bcc1a7b6
