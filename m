From: "mm1995tk" <mm1995tk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dalfox: build with rustPlatform
Date: Tue, 30 Jun 2026 13:37:09 +0000
Message-ID: <537065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537065
X-GitHub-Login: mm1995tk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`dalfox` was rewritten from Go to Rust in [v3.0.0](https://github.com/hahwul/dalfox/releases/tag/v3.0.0), but the nixpkgs package is still built with `buildGoModule` (`vendorHash = null`). The source tree no longer contains any Go module (it now has `Cargo.toml`/`Cargo.lock`/`src/`), so `buildGoModule` produces an **empty output with no `dalfox` binary** — the build "succeeds" but installs nothing.

The package has therefore been effectively broken since the 3.0.0 bump (#517730); every auto-update since (3.0.2 → 3.1.2) only refreshed the version/hash while keeping the wrong builder.

This PR switches the package to `rustPlatform.buildRustPackage`.

### Verification

Built on `x86_64-linux`:

```console
$ result/bin/dalfox --version
dalfox 3.1.2
```

The default `cargo test` check phase passes, so no `doCheck = false` is needed.

> Disclosure: this change was prepared with AI assistance (Claude Code, model Claude Opus 4.8). The diagnosis, build, and `result/bin/dalfox` verification above were carried out and reviewed before submitting, per the automation/AI policy.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537065
base-commit: a6205d05f5441f65dc62a07246b7e150606e96a7
