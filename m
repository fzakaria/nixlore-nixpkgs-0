From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] upki: 1.0.0-beta.3 -> 1.0.1
Date: Sun, 18 Oct 2026 15:55:08 +0000
Message-ID: <575646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575646
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit updates the `upki` pkg from 1.0.0-beta.3 to 1.0.1, the latest release available at the time of writing. See the [v1.0.1](https://github.com/rustls/upki/releases/tag/v1.0.1) and [v1.0.0](https://github.com/rustls/upki/releases/tag/v1.0.0) release notes, or the [diff between 1.0.0-beta.3 and 1.0.1](https://github.com/rustls/upki/compare/upki-1.0.0-beta.3...v1.0.1) for more information.

One new `preCheck` step is required to prevent the [`fetch_with_stale_local_manifest()`](https://github.com/rustls/upki/blob/21de8ff3fbe0e2f739113acaf42f57576ea1f4b8/upki-cli/tests/integration.rs#L426-L486) test from failing in the nix build environment due to upstream assumptions about test fixture data dates relative to local cache mtime.

cc @skyesoss: I also tacked on a commit adding myself to the maintainers list for both the pkg and the module. LMK if you're uncomfortable with that and I can drop it. Otherwise, I'm happy to help maintain this both a nixos user and an upstream contributor to `upki` and [related specs](https://c2sp.org/upki-revocation@v1.0.0).

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575646
base-commit: 2d9fcea894a38dcf605a691e296b793f455ea004
