From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.inject: 5.3.0 -> 5.3.0-unstable-2026-01-05
Date: Sun, 29 Mar 2026 15:06:49 +0000
Message-ID: <504717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504717
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump to upstream master to fix test failures on Python 3.14, where the implicit event loop from `asyncio.get_event_loop()` was removed. The upstream fix (commit 3d525d0) is not part of any release yet.

Since v5.3.0 the library code changes are:

1. Ruff formatting (87c6496) - purely cosmetic (string quotes, type hints style, noqa comments). This is what made the patch context not match when I tried to cherry-pick 3d525d0.
2. `allow_override=True` for `Hashables` (3d19a2e) - bug fix, additive
3. Type hint updates (0e8ee5c) - cosmetic
4. attr descriptor rewrite + attr_dc alias (476bebf, b14f45d, b0fabaf) — new/changed feature
5. inject.attr auto-discovery (29714bb) - new feature
6. CI/test/linting/directory rename - non-functional

Removed the update script to avoid having package reverts from the updater.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/504717
base-commit: e0914af9b2f1aaef8f94214b8ba662850eff0a82
