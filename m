From: "meillaya" <meillaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hoard-artifact: init at 0.1.0
Date: Sun, 15 Nov 2026 23:31:18 +0000
Message-ID: <588800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588800
X-GitHub-Login: meillaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds `hoard-artifact`, a Rust workspace for verifiable, content-addressed model
artifacts. The attribute is `hoard-artifact` because `hoard` already exists in
nixpkgs (Hyde46/hoard, a different project). The package installs `hoard` (the
artifact CLI: `inspect`, `hash`, `manifest`, `fetch`, `verify`, `store`, `push`)
and `hoard-gguf` (the strict GGUF parser and inspector).

Upstream: https://github.com/meillaya/hoard (Apache-2.0, Rust 1.99, edition
2024, committed `Cargo.lock`). The 0.1.0 crate set is published on crates.io:
`hoard-gguf`, `hoard-core`, `hoard-hf`, and `hoard-artifact`.

`buildRustPackage` builds the whole workspace. The dependency tree enables
`aws-lc-rs` through `rustls`, so the expression passes `pkg-config` and
`aws-lc` for nixpkgs' `AWS_LC_SYS_USE_SYSTEM=1`; a `preCheck` points
`SSL_CERT_FILE` and `SSL_CERT_DIR` at `cacert` because the Hub client tests
build a `reqwest` client backed by the system root store. Tests that need the
gitignored real GGUF corpus skip when it is absent, and the live Xet test is
ignored upstream.

The expression pins tag `v0.1.0`. `src.hash` and `cargoHash` were computed from
clean `lib.fakeHash` builds.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy] (disclosure below).
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

The two commits are split per the commit convention: `maintainers: add meillaya`
adds the maintainer entry, and `hoard-artifact: init at 0.1.0` adds the package.
`nixpkgs-review pr 588800` builds one package (`hoard-artifact`) on
`x86_64-linux` at commit `70f52a3e`.

## AI disclosure

This contribution was prepared with assistance from DeepSeek Harness 0.2.1-rc.5 using the
deepseek-flash model. The submitter, `meillaya`, reviewed the package
expression, build, tests, and this description and is responsible for the
contribution.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests
[lib/tests]: https://github.com/NixOS/nixpkgs/tree/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588800
base-commit: f56b569ce1aa736c03b0e9ec068b25da9a8a4ebd
