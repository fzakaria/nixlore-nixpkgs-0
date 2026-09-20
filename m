From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchPnpmDeps: add fetcherVersion 5
Date: Sun, 20 Sep 2026 19:17:20 +0000
Message-ID: <565315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565315
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

When pnpm's global virtual store is enabled, `fetchPnpmDeps` currently archives materialized packages under `v11/links`. Package payloads there may contain JSONC, which fails the fetcher's JSON metadata normalization. Generated bin shims also contain build-directory paths, so retaining `links` makes the fixed-output derivation non-reproducible.

Add `fetcherVersion = 5`, which redirects virtual-store materialization to a temporary directory and archives only the content-addressable store and its metadata. `pnpmConfigHook` reconstructs the virtual store during its offline install. Version 4 remains supported.

The pnpm 12 regression test enables the global virtual store and uses `@pnpm/npm-conf@3.0.3`, which ships a JSONC file. It verifies that:

- the pnpmDeps archive does not contain `v11/links`;
- `pnpmConfigHook` recreates `v11/links` offline;
- the package payload remains byte-for-byte unchanged;
- generated TypeScript bin shims work.

Related: #501300, #537020

## Testing

- `nix build .#tests.pnpm.pnpm_12_v5`
- rebuilt `tests.pnpm.pnpm_12_v5.pnpmDeps` twice with the same fixed-output hash
- `git diff --check`

## Automation disclosure

The implementation, tests, commit message, and this pull request summary were developed with assistance from the pi coding agent using GPT-5.6-sol and manually reviewed.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/565315
base-commit: 0efde09fa2afb93d2ed7e9c643b4603acee2f0ea
