From: "yasunori0418" <yasunori0418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clipcat: fix build with rustc 1.99
Date: Thu, 22 Oct 2026 12:25:24 +0000
Message-ID: <577348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577348
X-GitHub-Login: yasunori0418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc 1.99 removed the `no_mangle_generic_items` and `repr_transparent_non_zst_fields` lints. clipcat 0.26.0 sets `renamed_and_removed_lints = "deny"` in its workspace lints, so the build fails.

This applies the upstream commits that drop those lints (no release contains them yet):

- xrelkd/clipcat@9761d95bfa267cb1c5b28ac27c4b63572b915f04
- xrelkd/clipcat@424fcef2d4e98a256d2897a2e901a9f7d28f0fd6

`Cargo.lock` is unchanged, so `cargoHash` stays the same. The patches can be dropped on the next upstream release.

Resolves #577346

AI disclosure: this change and PR description were drafted with Claude Code (claude-opus-5-5). I reviewed them and verified the build locally (see below).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577348
base-commit: 5c1fee47b6e7fe5373b1edc75153cd21633864df
