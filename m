From: "tiferrei" <tiferrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] element-call: 0.11.1 -> 0.18.0
Date: Tue, 24 Mar 2026 14:48:12 +0000
Message-ID: <503067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503067
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps element-call from 0.11.1 to 0.18.0. See the [upstream changelog](https://github.com/element-hq/element-call/releases) for user-facing changes across the seven intervening releases.

⚠️ Would appreciate a review from maintainer / contributors knowledgeable of yarn in nix to scrutinise the suggested fix.

This was a non-trivial update due to changes in how `matrix-js-sdk` is declared as a git workspace dependency:

- `missing-hashes.json` regenerated for updated native binaries (esbuild 0.25.1+0.27.2, rollup 4.50.1, @parcel/watcher 2.5.1, @sentry/cli 2.50.2, @oxc-resolver 11.19.1 new)
- `preConfigure` now builds `matrix-js-sdk` (TypeScript → `lib/`) before the main Vite build, as element-call v0.18.0 imports directly from `matrix-js-sdk/lib/`
- `YARN_CHECKSUM_BEHAVIOR=ignore` suppresses a yarn checksum mismatch on the `matrix-js-sdk` git package: the checksum in `yarn.lock` was computed against a developer checkout with pre-compiled `lib/`; `nix-prefetch-git` stores a bare working tree so the repack at build time produces a different zip hash. This is safe as the offline cache is already verified by the Nix FOD hash.
- Added `passthru.tests.build` verifying `index.html` and `assets/` exist in `$out`

Resolves #491817

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

**Unchecked items rationale:**
- Binary files: element-call is a static web app; `$out` contains `index.html` + `assets/`, no executables
- NixOS/Nixpkgs release notes: pure package update, no module changes, no breaking API
- `nixpkgs-review --systems x86_64-darwin` blocked by pre-existing dotnet eval error in nixpkgs master; built directly with `nix build .#element-call --system x86_64-darwin` instead

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503067
base-commit: e0a68d3ed1ef74cb0a97db13ce766c7bf4d5df51
