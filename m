From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskellPackages.{cryptostore,jwt}: use crypton and ram
Date: Tue, 08 Dec 2026 13:04:21 +0000
Message-ID: <599234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599234
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cryptostore 0.6.0.0 can build against crypton and the forks around it instead of the abandoned cryptonite stack, behind its manual `use_crypton` flag (off by default). This turns the flag on and passes crypton, crypton-asn1-encoding, crypton-asn1-types, crypton-pem, crypton-x509, crypton-x509-validation, ram and time-hourglass in place of cryptonite, asn1-encoding, asn1-types, pem, x509, x509-validation, memory and hourglass, so none of those stay in its closure.

jwt 0.12.0 currently fails on haskell-updates because it requires cryptostore < 0.6. Upstream fixed that in [haskell-jwt#13](https://github.com/puffnfresh/haskell-jwt/pull/13) (merged, not released yet), which allows cryptostore 0.6 only together with jwt's `use_crypton` and `use_ram` flags, so that its types match a cryptostore built with crypton. The second commit fetches that change (only `jwt.cabal`), turns both flags on and passes crypton, crypton-x509, crypton-x509-store and ram in place of cryptonite, x509, x509-store and memory. This lets github-app-token build again. jwt's other active dependents still fail, as they do now: google-cloud-common requires jwt 0.11, and gmail-simple passes cryptonite's RSA types to jwt, so it has to move to crypton itself.

The third commit runs jwt's test suite instead of skipping it; only its doctests stay off, because they call `cabal`.

cryptostore's other reverse dependencies, simplexmq and xml-verify, have been marked broken since 2023.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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

AI disclosure: Claude Code (Claude Opus 5.5) was used in the process.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/599234
base-commit: 531f3f8db12110f0f86e9bf6ea59d03b31022a3e
