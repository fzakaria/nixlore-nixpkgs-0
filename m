From: "abus-sh" <abus-sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python314Packages.base64io: fix test_base64io_decode_readlines test
Date: Wed, 23 Sep 2026 15:01:00 +0000
Message-ID: <566228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566228
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Python 3.14 changed the value of `io.DEFAULT_BUFFER_SIZE`, which broke some assumptions in the test case `test_base64io_decode_readlines`. I changed the test case and test case parameters to depend on `io.DEFAULT_BUFFER_SIZE` to fix this. This change is backwards compatible with old versions that use the original value of `io.DEFAULT_BUFFER_SIZE` (tested with Python 3.13).

I have an [open PR](https://github.com/aws/base64io-python/pull/55) upstream to fix this issue. If the preference would be to wait and see if upstream accepts the changes, I can pause this PR until a decision is made there.

I believe this fix resolves parts of the following tracking issues:

- https://github.com/NixOS/nixpkgs/issues/565344
- https://github.com/NixOS/nixpkgs/issues/475732
- https://github.com/NixOS/nixpkgs/issues/563742

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/566228
base-commit: 7115c859d6c700e40b3b7b296914ae15c6b77726
