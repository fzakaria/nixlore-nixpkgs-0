From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libxmp: Apply patch for issue on big-endian, disable some tests on big-endian
Date: Wed, 04 Nov 2026 21:32:25 +0000
Message-ID: <583328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583328
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did afew bug reports to upstream after hitting test failures on powerpc64, and submitted a fix for one of them.

This applies the patch (can't fetch because not merged yet), and disables the other reported-borked tests on big-endian.

---

Reports:

- https://github.com/libxmp/libxmp/issues/1035
  This one I submitted a fix for, because it's the first one that I looked into.
- https://github.com/libxmp/libxmp/issues/1036
  This one actually affects all archs! On powerpc64 a test fails because, due to `struct` members data being padded/aligned/whatever differently on that arch, a struct member *doesn't* get accidentally partially overwritten by an off-by-one `memset` on a different member, but the test's known-good data *expects* it to be.
- https://github.com/libxmp/libxmp/issues/1037
  Something's off in the generated data for that module type on big-endian, needs more investigation.
- https://github.com/libxmp/libxmp/issues/1038
  Hash mismatch in a test due to multi-byte sample data in native endianness getting read byte-per-byte.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
  Everything I do is 100% Human :green_heart:, `#NoAI`
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] powerpc64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583328
base-commit: 78cdcd750d181df343753758c21a753fb463e348
