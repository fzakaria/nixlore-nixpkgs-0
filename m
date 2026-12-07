From: "willcl-ark" <willcl-ark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] secp256k1: build with cmake
Date: Mon, 07 Dec 2026 10:37:36 +0000
Message-ID: <598702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598702
X-GitHub-Login: willcl-ark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is deprecating the Autotools build system in favor of CMake (https://github.com/bitcoin-core/secp256k1/issues/2012). Switch the secp256k1 derivation from autoreconfHook to cmake, preserving the existing module configuration and tying test targets to doCheck.

Pass relative CMAKE_INSTALL_LIBDIR and CMAKE_INSTALL_INCLUDEDIR values to work around upstream GeneratePkgConfigFile.cmake prepending prefix to absolute GNUInstallDirs paths
(https://github.com/bitcoin-core/secp256k1/pull/2015).

Also update basicswap's secp256k1.overrideAttrs to pass CMake flags and doCheck = false instead of appending to configureFlags.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `3a1cb62356f46e24241ebb7c8cb9c1b4bf9303bd`

---
### `x86_64-linux`

  ⏩ 25 packages marked as broken and skipped:

- glow-lang
- haskellPackages.bitcoin-compact-filters
- haskellPackages.bitcoin-payment-channel
- haskellPackages.bitcoin-scripting
- haskellPackages.bitcoin-keys
- haskellPackages.bitcoind-rpc
- haskellPackages.bitcoind-regtest
- haskellPackages.generic-pretty-instances
- haskellPackages.haskell-opentimestamps
- haskellPackages.bitcoin-address
- haskellPackages.electrs-client
- haskellPackages.azimuth-hs
- haskellPackages.haskell-opentimestamps-client
- haskellPackages.bip32
- haskellPackages.libsecp256k1
- haskellPackages.lnurl
- haskellPackages.rbpcp-api
- haskellPackages.secp256k1
- haskellPackages.signable
- haskellPackages.haskoin-bitcoind
- haskellPackages.slip32
- haskellPackages.haskoin-wallet
- haskellPackages.btc-lsp
- haskellPackages.lnurl-authenticator
- haskellPackages.lnd-client

  ⏩ 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  ❌ 3 packages failed to build:

- haskellPackages.web3-tools
- haskellPackages.hevm
- echidna

  ✅ 56 packages built:

- emiluaPlugins.secp256k1
- basicswap
- btcli
- electrum
- blockstream-electrs
- haskellPackages.haskoin-core
- haskellPackages.secp256k1-haskell
- ocamlPackages.secp256k1 (ocamlPackages_latest.secp256k1)
- python313Packages.electrum-ecc
- haskellPackages.haskoin-node
- haskellPackages.haskoin-store-data
- python313Packages.coincurve
- python313Packages.bip32
- python313Packages.ledger-bitcoin
- haskellPackages.haskoin-store
- jami
- python313Packages.pylightning
- python313Packages.pyln-proto
- python313Packages.python-secp256k1-cardano
- python313Packages.secp256k1
- python313Packages.pyln-bolt7
- python313Packages.pyln-client
- python314Packages.bip32
- python313Packages.electrum-aionostr
- python314Packages.coincurve
- python314Packages.bittensor
- python314Packages.electrum-ecc
- python314Packages.eth-account
- python314Packages.eth-keyfile
- python314Packages.eth-keys
- python314Packages.eth-tester
- python314Packages.ledger-bitcoin
- python314Packages.py-evm
- python314Packages.electrum-aionostr
- python313Packages.eth-keyfile
- python314Packages.pylightning
- python314Packages.pyln-proto
- python314Packages.python-secp256k1-cardano
- python314Packages.secp256k1
- python314Packages.pyln-bolt7
- python314Packages.slither-analyzer
- secp256k1
- slither-analyzer
- strfry
- python313Packages.eth-keys
- python313Packages.py-evm
- python314Packages.pyln-client
- python314Packages.web3
- python313Packages.eth-account
- python313Packages.eth-tester
- python313Packages.web3
- python313Packages.slither-analyzer
- tests.pkg-config.defaultPkgConfigPackages.libsecp256k1
- zeronet-conservancy
- python313Packages.bittensor
- trezorctl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598702
base-commit: 09a32ca73feeb148758995f6617770490bb7b48a
