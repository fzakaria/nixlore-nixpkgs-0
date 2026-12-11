From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskell.compiler.ghc948: bootstrap from ghc902Bootstrap where available
Date: Fri, 11 Dec 2026 00:11:57 +0000
Message-ID: <600566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600566
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211001157.SvO0LsEciHpNvmNRUiaZb5rPy9fjx8JDN7UnR7eN4gI@z>

Part of https://github.com/NixOS/nixpkgs/issues/503150
Stacked on https://github.com/NixOS/nixpkgs/pull/599909, so only the last commit is new

`haskell.compiler.ghc948` boots from `haskell.packages.ghc902Bootstrap` where `ghc902Bootstrap` is available on the build platform, which is x86_64-linux with glibc, and from `ghc902Binary` elsewhere.  `ghc967` boots from `ghc948` on x86_64-linux, so its derivation changes too.  Derivations on other platforms, and `ghc984` and newer, are unchanged.

On a 4-core runner the chain from 6.2.2 to 9.0.2 takes about 7 h 50 min, its longest derivation is `ghc-6.2.2-stage2-hc` at 2 h 36 min, and `ghc948` takes 53 min.  Built with the sandbox on: `ghc948`, `ghc967` (58 min), `hello`, `zlib`, `file-embed`, `unix-time` and `aeson` from `haskell.packages.ghc948` with their tests, and `hello` from `haskell.packages.ghc967`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/600566
base-commit: 4b628cdf8324f6219c83c9bc7204260ed521033d
