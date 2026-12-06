From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskellPackages: unbreak string-random, fakedata, hedgehog-fakedata and clash-lib-hedgehog
Date: Sun, 06 Dec 2026 20:05:24 +0000
Message-ID: <598433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598433
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

string-random's test suite needs pcre-heavy, whose pcre-light depends on pcre, which has been dropped from Nixpkgs. That leaves string-random transitively broken, and with it fakedata, hedgehog-fakedata, quickcheck-string-random and clash-lib-hedgehog.

Instead of disabling the tests, this applies hiratara/hs-string-random#29, which switches the test suites to pcre2 (it bundles the PCRE2 library), and swaps the test dependency to match. hiratara/hs-string-random#30 raises quickcheck-string-random's `QuickCheck < 2.16` bound, so it builds with Stackage's 2.17. Both patches stop applying once upstream releases them.

The first commit removes the obsolete `clash-lib-hedgehog < 1.9` pin. It was added to match clash-lib from Stackage, which was 1.8 at the time; Stackage now has clash-lib 1.10.4, while the pinned 1.8.5 requires `clash-lib == 1.8.5`. Without the pin, hackage2nix picks 1.10.4, so once fakedata builds, clash-lib-hedgehog builds too.

With all three, string-random's tests pass again, and so do fakedata's, hedgehog-fakedata's and quickcheck-string-random's.

AI disclosure: Claude Code (Claude Opus 5.5) was used in the process.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598433
base-commit: 3e703b9aa9968248e61361e5d0f6df227cf00ee5
