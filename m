From: "n4kama" <n4kama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pinentry_mac: 1.1.1.1 -> 1.3.1.1
Date: Mon, 08 Jun 2026 21:35:11 +0000
Message-ID: <529678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529678
X-GitHub-Login: n4kama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `pinentry_mac` from 1.1.1.1 to the latest GPGTools release, [v1.3.1.1](https://github.com/GPGTools/pinentry/releases/tag/v1.3.1.1), and adds myself as maintainer of this previously-unmaintained package.

Two notes for reviewers:

- The `gpg-error.m4` bundled in the 1.3.1.1 source is too old to locate `libgpg-error` via `gpgrt-config` (it only finds the now-deprecated `gpg-error-config` stub), which breaks `configure`. Fixed in `postPatch` by copying the updated macro from `libgpg-error`'s dev output — mirroring the existing `libassuan.m4` workaround already in the file.
- The `macosx/*.xib` UI sources are byte-identical between v1.1.1.1 and v1.3.1.1, so the pregenerated `.nib` files are intentionally kept as-is; no Xcode/`ibtool` regeneration was needed (the package's `updateScript` would normally regenerate them on a Mac with Xcode).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529678
base-commit: 5b40b62125f71f9a8c36c064239a183fffdae493
