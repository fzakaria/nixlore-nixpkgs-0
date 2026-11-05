From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] botan3: 3.13.0 -> 3.14.1
Date: Thu, 05 Nov 2026 08:49:59 +0000
Message-ID: <583520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583520
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclosure: the bug fixes for this botan bump were created with AI (Claude Opus 5.5).

## Things done

I reviewed the botan bump by the auto update bot (#583447) and looked at the build/test failures.
The all come from changed default behavior or harder checks in Botan 3.14.0, see: https://botan.randombit.net/news.html#version-3-14-0-2026-11-04

Most notably, ECDSA now uses randomized signature by default (probably because they are more secure in the eye of e.g. BSI or NIST). This leads to test suite failures for KeepassXC and ChiPass (KeepassXC fork). Haskell's botan-low also fails on related issues (tests try to use DSA parameters no longer allowed). I fixed and reviewed this with AI.

The KeepassXC issue is tracked in: https://github.com/keepassxreboot/keepassxc/issues/14017
The ChiPass issue is tracked in: https://codeberg.org/ChiPass/ChiPass/issues/260
The botan-low issues is tracked in: https://github.com/haskell-cryptography/botan/issues/145

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583520
base-commit: ad47672155d730c66a6f2b497851280778f7d017
