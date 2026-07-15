From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] geographiclib: fix multi-output CMake import prefix
Date: Wed, 15 Jul 2026 16:38:10 +0000
Message-ID: <542288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542288
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

geographiclib 2.7 is split into `dev` / `doc` / `out`. The multiple-outputs
setup hook moves `lib/cmake` into `$dev`, but the shared library and the
command-line tools stay in `$out`. The exported CMake targets file uses
relative `${_IMPORT_PREFIX}` paths computed from its own location, so it
resolves to the `$dev` prefix. Downstream `find_package(GeographicLib)`
consumers therefore get `…-dev/lib` / `…-dev/bin` paths that don't exist and
fail to link.

Fix it by dropping the `dev` output so `lib/cmake` ships alongside the library
in `$out` and `${_IMPORT_PREFIX}` resolves correctly. The `doc` output — the
bulky part — stays split off. This addresses the root cause rather than
rewriting the generated CMake file in `postFixup`, and folds only ~388 KB of
headers + CMake files back into `$out`.

`supercell-wx` already worked around this exact bug by overriding the package
to a single output, with a `FIXME` referencing NixOS/nixpkgs#144170. That
workaround is removed here, and `supercell-wx` builds against the default
package.

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
  - [ ] x86_64-darwin
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

Verification performed (x86_64-linux):

- `nix build .#geographiclib` — succeeds; the exported
  `geographiclib-targets-release.cmake` now resolves `${_IMPORT_PREFIX}` to
  `$out`, and `.so` / tool paths exist.
- `nix build .#geographiclib.tests.cmake-consumer` — a minimal project that
  does `find_package(GeographicLib REQUIRED)` and links against
  `GeographicLib::GeographicLib_SHARED` compiles and links.
- `nix build .#supercell-wx` — the real-world consumer builds against the
  default package with its workaround removed.

## Automation/AI disclosure

This contribution was produced with LLM-based AI assistance (Claude Code Opus
4.8), including this PR summary. A responsible person (@jfroche) reviewed the
changes before submission. Confidence in the output was established via the
automated verification above (`geographiclib` build, and a full `supercell-wx` build) in addition to manual review.
Each commit carries an `Assisted-by:` trailer per the policy.

cc @NixOS/geospatial

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542288
base-commit: e1a41bb89e1d1e6dfb2173b927b15bd37a0c46a2
