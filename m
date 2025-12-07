From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] floresta: init at 0.9.0
Date: Sun, 07 Dec 2025 23:31:29 +0000
Message-ID: <468827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468827
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Floresta is a lightweight, fully-validating Bitcoin node built on the Utreexo accumulator. It is written in Rust and ships two binaries: `florestad` (daemon with integrated Electrum server) and `floresta-cli` (client). Users can run a pruned validating node with tiny disk requirements, serve Electrum for wallets, or interact via JSON-RPC and the CLI; validation relies on Utreexo proofs instead of storing the full UTXO set.

Tests are disabled in nixpkgs because they require external daemons (bitcoind/utreexod).

Upstream has its own Nix packaging. They also provide libfloresta. I excluded it here, since it lacks header files and it is unclear how to use the library from other languages. Floresta author mentioned FFI support in [the yearly update article](https://blog.dlsouza.lol/2024/08/01/florestad.html), but I couldn't find it, maybe it is still planned.

Upstream repository: https://github.com/getfloresta/Floresta

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/468827
base-commit: 27c820d5b4693c030d1a516d6f0de6614164a165
