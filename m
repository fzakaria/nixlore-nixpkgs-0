From: "ChanningHe" <ChanningHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] komodo: 1.19.5 -> 2.2.0
Date: Wed, 10 Jun 2026 03:07:31 +0000
Message-ID: <530194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530194
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Updates `komodo` from 1.19.5 to 2.2.0, moving the package onto the Komodo v2 release line.

The `r-ryantm` auto-update for this package has been stalled: #450123 targeted a development pre-release (`2.0.0-dev-90`), was marked as draft, went stale, and developed merge conflicts. This PR supersedes it by jumping straight to the latest stable release, **v2.2.0**.

### Changes

- Drop `rustc-1_9_2-fixes.patch`. Upstream fixed this issue in v2".
- Add `pkg-config` + `openssl`. v2 pulls in the `openssl-sys` crate and links against system OpenSSL.
- `meta.mainProgram`: `komodo` -> `km`.
- Strip `xtask` from `$out/bin` — it is a workspace-internal build helper, not a user-facing program.

### Supersedes

Supersedes #450123 (stale automated update targeting a dev pre-release).

Changelog: https://github.com/moghtech/komodo/releases/tag/v2.2.0
Upgrade guide (v1 -> v2): https://github.com/moghtech/komodo/releases/tag/v2.0.0

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/530194
base-commit: 4982cc4cfbc4f42649075087dded0ab3cfb18092
