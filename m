From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nushellPlugins.polars: fix build
Date: Mon, 27 Jul 2026 15:48:33 +0000
Message-ID: <546343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546343
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nu_plugin_polars` 0.114.1 pins `ethnum` 1.5.2, which constructs a
`TryFromIntError` by transmuting from `()`. That no longer compiles with
Rust 1.97 because the two types have different sizes.

Carry the [lockfile update already merged in Nushell] to use
[`ethnum` 1.5.3]. That release replaces the unsound transmute with a safe
integer conversion.
This patch can be dropped when the next Nushell release containing the
lockfile update reaches Nixpkgs.

Resolves #546250.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Validation:

- `nix-build -A nushellPlugins.polars --no-out-link`
- 212 package tests passed, 0 failed, 1 pre-existing test filtered
- `nu_plugin_polars --help`
- `nixfmt` and `git diff --check`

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
[lockfile update already merged in Nushell]: https://github.com/nushell/nushell/commit/1139611e188d5fc2b0264b8b24d7d38da160f05b
[`ethnum` 1.5.3]: https://github.com/nlordell/ethnum-rs/releases/tag/v1.5.3

Assisted-by: OpenAI Codex (GPT-5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546343
base-commit: 35b4653c48a52528765ecb17c246c5e7b91b2377
