From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stalwart_1: 1.2.2 -> 1.2.3; stalwart_1: fix cargo feature resolution failure with fdb; stalwart_1.webui: 2.1.2 -> 2.1.3
Date: Fri, 04 Dec 2026 22:35:59 +0000
Message-ID: <597705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597705
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v1.2.3
* diff: https://github.com/stalwartlabs/stalwart/compare/v1.2.2...v1.2.3
* upstream has decided to use `deps:` syntax [0] with `foundationdb`. All
  packages built with `rustPlatform.buildRustPackage` use `cargo-auditable`,
  so when `cargo metadata` is invoked. Cargo feature resolution fails.
  This is a known issue with `cargo-auditable` [2], and root cause identified
  in `Cargo` [1] (3.5 years ago).
* workaround is similar to https://github.com/NixOS/nixpkgs/pull/575504
  by introducing `foundationdb` as alias

Related to:
 [0] https://github.com/stalwartlabs/stalwart/compare/v1.2.2...v1.2.3#diff-763541ed43f28ea1e62da502d8b90f324aa31695099c86ab60985207d548e1d3R77
 [1] https://github.com/rust-lang/cargo/issues/12336
 [2] https://github.com/rust-secure-code/cargo-auditable/issues/124

---

stalwart_1.webui: 2.1.2 -> 2.1.3

* changelog: https://github.com/stalwartlabs/webui/releases/tag/v2.1.3
* diff: https://github.com/stalwartlabs/webui/compare/v2.1.2...v2.1.3

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/597705
base-commit: 67821ab60ed48c577c4b6e53be700e9d5458b639
