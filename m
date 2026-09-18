From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] buildstream: fix and re-enable all disabled tests
Date: Fri, 18 Sep 2026 22:23:01 +0000
Message-ID: <564730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564730
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildstream`'s checkPhase had a growing pile of `disabledTests`/`disabledTestPaths`, most of it stale or under-explained. I went through each exclusion to see what still actually fails vs. what was just never revisited, and fixed everything that turned out to be fixable:

- `test_fixed_cas_import`, `test_random_cas_import`, `test_source_pull_partial_fallback_fetch` were disabled for bugs that no longer reproduce — just re-enabled them.
- `tests/internals/cascache.py` (4 tests) was failing because the dummy `buildbox-casd` scripts it spawns use an `/usr/bin/env sh` shebang, and `/usr/bin/env` doesn't exist in the Nix build sandbox. Rewriting the shebang to an absolute store path in `postPatch` fixes it.
- `test_source_mirror_plugin[pip]` needs a `sample-plugins` fixture package (shipped in buildstream's own source tree, normally installed via `tox`) to be importable via `importlib.metadata`. Built it as its own derivation and added it to `nativeCheckInputs`.
- The remaining 4 tests (`test_patch_sources_cached_1/2`, `test_source_cache_key`, `test_custom_transform_source`) were crashing because `buildbox-casd` defaults to FUSE-based staging, and `/dev/fuse` isn't available in the sandbox. `buildbox-casd` has a `BUILDBOX_STAGER=copy-or-link` env var for exactly this (forces its hardlink/copy backend instead), so I set that in `preCheck`.

End result: `disabledTests`/`disabledTestPaths` are gone entirely, full suite passes clean (1800 passed, 0 failed).

Each fix is its own commit so they're easy to review/revert independently.

This work was done with heavy AI (Claude Code) assistance — investigating each failure, reading buildbox's C++ source to find the staging-backend env var, and drafting the patches — all verified by me via repeated full local test runs before committing.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/564730
base-commit: 97a1da568c9befe61fdf7acbd5568b6c879dd8d6
