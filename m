From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] blesh: build from source
Date: Wed, 10 Jun 2026 14:05:28 +0000
Message-ID: <530376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530376
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #521218: switch `src` from the prebuilt nightly tarball to
`fetchFromGitHub` and build from source, wire up
`passthru.updateScript`, and fix the stale-cache issue reported after
that PR landed. I'm also adding myself as maintainer, deferred from
#521218 to this follow-up (see the discussion there).

This doesn't change which codebase the package follows: the nightly
tarball is itself a CI build of master, so building from master tracks
exactly what the package already shipped. Master-tracking also has
upstream precedent: the AUR `blesh-git` package, maintained by the
ble.sh author themself, builds from master the same way.

Building from source enables automated updates: the nightly tarball
embeds a date and commit hash in its filename, which update tooling
cannot predict, while `fetchFromGitHub` works mechanically with
`unstableGitUpdater`. The version-bump commit in this PR was produced
by running the update script, so the full flow (update, build, test)
is exercised here. I went with `unstableGitUpdater` rather than the
`nix-update-script` invocation I sketched in #521218, because its
`tagFormat` cleanly excludes the moving `nightly` and `spike-*` tags
and it produces the conventional `0.4.0-devel3-unstable-<date>`
version. `shallowClone = false` because the newest `v*` tag is years
behind HEAD, so progressive deepening would fetch full history anyway.

It also means the test suite actually runs now. The old
`doCheck = true` was silently a no-op: the tarball ships no Makefile,
so checkPhase printed "no Makefile or custom checkPhase, doing nothing"
and skipped everything. The new package runs upstream's suite on every
build; all 27 sections pass with 0 failures on aarch64-darwin and
aarch64-linux. `checkTarget = "check"` is required because stdenv's
auto-detection probes `make -n check` without makeFlags, and ble.sh's
GNUmakefile aborts at parse time when `BLE_GIT_COMMIT_ID` is missing.
Upstream's two timing-sensitive sleep tests are flaky in sandboxes;
upstream itself skips them on GitHub CI behind a
`CI=true && GITHUB_ACTION` guard, which `preCheck` reuses.

The `ble.pp` patch addresses the cursor disappearance reported in
https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4639643655
(analysis in
https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4641313131):
ble.sh invalidates caches by mtime comparison and keys the cache
directory by MAJOR.MINOR only. Nix normalizes store mtimes to 1970, so
invalidation never fires, and old and new packages share
`~/.cache/blesh/0.4/`. A terminal cache from 0.4.0-devel3 (predating
`_ble_term_rmcivis`) survives the upgrade and the new code hides the
cursor without restoring it. The patch keys the cache by the full
version string (commit id included), so every update gets a fresh
directory. Stale per-version directories accumulate (~100 kB each).

User-visible changes: docs move from `share/blesh/doc/` to
`share/doc/blesh/` (the standard location used by `make install`);
`ble --version` reports `0.4.0-devel4+<short rev>` while the package
version stays tag-based per the `-unstable` convention; the empty
`cache.d/` and `run/` directories are no longer shipped (at runtime
ble.sh prefers the XDG paths; the in-store fallbacks are read-only and
unusable anyway). `share/blesh/ble.sh`, `contrib/`, and `blesh-share`
are unchanged.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/530376
base-commit: 635f366cf910d55bf5ebb489c5bc3394832aa0ec
