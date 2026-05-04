From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] subtensor: init at 438
Date: Mon, 04 May 2026 02:09:32 +0000
Message-ID: <516308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516308
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/opentensor/subtensor is the blockchain layer of https://bittensor.com, a decentralised network for machine learning.

This packages the node-subtensor binary needed to run a full node or validator.

The derivation implements a slightly contrived workaround for an issue with `fetchCargoVendor`;
The package internally spawns a second `cargo` invocation, which tries to resolve the vendored deps without the lock file containing all the overrides by `fetchCargoVendor`.
(Note we can't just copy the lock file, as the path it'll spawn in is not constant (`$CARGO_TARGET_DIR/<triple>/release/build/<pkg>-<hash>/out/wbuild/`))
It ends up looking up relative paths of vendored crates, but the vendoring breaks the original intended relative paths.
To deal with this, a small python script rewrites the relative paths in the `Cargo.toml` files to point to the vendored paths.

I'm not entirely sure whether this is something `fetchCargoVendor` should be doing. Unless reviewers notice something I'm missing here, I'll file a bug report after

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/516308
base-commit: b7a35c8ffd1750756f83007a49310eac486cc74e
