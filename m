From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] nixVersions: drop nix_2_28 and nix_2_30
Date: Sat, 25 Apr 2026 11:05:36 +0000
Message-ID: <513339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Nix 2.28 and 2.30 are no longer maintained upstream. 2.28 was the last release packaged via the monolithic `common-meson.nix` expression, and 2.30 was the last consumer of the lowdown 3.0 backport patch — both go away with this.

Consumers were moved to `nixVersions.nix_2_31` / `nixComponents_2_31` (or newer):

| Package | Result |
| --- | --- |
| `attic-client` | builds, with patch from https://github.com/zhaofengli/attic/pull/332 |
| `attic-server` | unchanged (does not link libnixstore) |
| `nickel` | default build unchanged; `enableNixImport = true` builds, one sandbox-only test skipped |
| `haskellPackages.nix-serve-ng` | switched to the upstream Lix code path (`-flix`) |
| `nix-plugins`, `nix-inspect`, `nixf` | build against 2.31 |
| `nixd` / `nixt` | build, with one-line `globals.hh` include patch |
| `nix-unit` | bumped to 2.34.0, builds against `nixComponents_2_34` |
| ~`nix-du`~ | handled in #513068 (must land first) |
| `nix-heuristic-gc` | **broken** (`nix::settings`, `Store::getUri`, `-std=c++20`) |

`ci/parse` and `lib/tests/release.nix` no longer reference 2.28.


## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable: built every non-broken consumer listed above
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513339
base-commit: 9299b730c28bdc537bf8fe53d933a6e754db474f
