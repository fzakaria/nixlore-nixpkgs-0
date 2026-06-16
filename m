From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] quake3arena: flag broken with a friendly message when pak0.pk3 is unavailable
Date: Tue, 16 Jun 2026 20:57:48 +0000
Message-ID: <532468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532468
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to the discussion in https://github.com/NixOS/nixpkgs/pull/530537#issuecomment-4723247678.

`quake3arena`'s `pak0.pk3` cannot be fetched automatically — it must be obtained from a legal copy of the game and added to the store by hand (`requireFile`). Until then the package fails to build, which shows up as noise during automated evaluation (Hydra, `nixpkgs-review`).

As suggested in review, the package should be `broken` conditional on its data being present — but without losing the helpful instructions a user needs to obtain the file.

## What changed

- `quake3arenadata` gains a **conditional** `meta.problems.broken` entry, present only while the required store path is missing. This:
  - marks the package unavailable (`meta.available = false`) so automated evaluation skips it instead of hitting a build failure, and
  - shows the user the actionable `pak0.pk3` instructions (via the custom `problems` message) rather than a generic "this package is broken" error.
- The `quake3` wrapper merges its content packs' `meta.problems`, so building the runnable `quake3arena` / `quake3arena-hires` surfaces the same message.
- The store-path probe is wrapped in `builtins.tryEval`: reading the unfree `src`'s `outPath` throws an "unfree license" error under restrictive configs (e.g. Hydra's tarball job), which would otherwise abort `meta` evaluation. String context is discarded so the probe never realises the file.
- Providing the file makes the store path exist and clears the problem — no `NIXPKGS_ALLOW_BROKEN` needed.
- The demo variants (`quake3demo`, `quake3demo-hires`) use ordinary `fetchurl` content and are unaffected.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Without the file: `quake3arena` / `quake3arenadata` are `meta.available = false` and refuse to evaluate with the friendly `pak0.pk3` instructions.
  - [x] Under a restrictive config (`allowUnfree = false`): `meta` evaluation no longer throws (regression that previously broke the tarball/eval CI job).
  - [x] After `nix-prefetch-url … pak0.pk3` (matching the declared hash): `meta.available` flips to `true` and `nix-build -A quake3arena` produces a working wrapper whose `baseq3/` contains the real game data.
  - [x] `quake3demo` still builds, confirming buildable variants are unaffected.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

Assisted-by: claude-code with claude-opus-4-8[1m]-high

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532468
base-commit: bdc60ed90f33b2eb9c41051ba6d336f1f91cfb7f
