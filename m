From: "friedenberg" <friedenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: migrate existing fork-added builders to upstream-aligned namespaces
Date: Sat, 02 May 2026 18:46:36 +0000
Message-ID: <515939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515939
X-GitHub-Login: friedenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Context

While resolving the namespace question for `pkgs.testers.batsLane` (#14), the comparison surfaced that this fork's existing additions in `overlays/amarbel-packages.nix` are all top-level on `final`:

- `buildGoApplication`, `buildGoCover`, `buildGoRace`, `mkGoEnv`, `mkVendorEnv`, `mkGoCacheEnv` — from `pkgs/build-support/gomod2nix/default.nix`
- `fetchGgufModel` — from `pkgs/build-support/fetch-gguf-model`
- `buildBunBinary`, `buildBunBinaries`, `buildZxScript`, `buildZxScriptFromFile`, `fetchBunDeps`, `mkBunDerivation`, `writeBunApplication`, `writeBunScriptBin`, `bun2nix-cache-entry-creator` — from `pkgs/build-support/bun2nix`

The new `batsLane` builder (#14) is going under `pkgs.testers.batsLane`, matching upstream nixpkgs convention (`pkgs.testers.runCommand`, `pkgs.testers.runNixOSTest`, etc.). For future-proofing toward eventual upstream PRs, the existing top-level builders should also move into namespaces that match how upstream organizes equivalents.

## What needs to happen

For each existing builder, identify the right upstream-aligned attribute path. Sketch — needs verification:

| Current (top-level) | Possible upstream-aligned home |
|---|---|
| `buildGoApplication`, `buildGoRace`, `buildGoCover`, `mkGoEnv`, `mkVendorEnv`, `mkGoCacheEnv` | gomod2nix is its own ecosystem; either keep flat or namespace under `pkgs.gomod2nix.*` |
| `fetchGgufModel` | likely top-level is fine — matches `fetchurl` / `fetchgit` upstream pattern |
| Bun helpers (`buildBunBinary`, …) | possibly `pkgs.bun.*` or stay flat — needs upstream-convention check |

These are guesses, not decisions. The work is research + implementation:

1. For each builder, determine whether upstream nixpkgs has a parallel pattern and what attribute path it uses.
2. Move the overlay wiring to extend the appropriate parent attrset (e.g. `final.gomod2nix = (prev.gomod2nix or {}) // { ... }`), or keep flat if upstream-aligned already.
3. Update internal references in this fork (none of these are referenced from `flake.nix` outputs except `gomod2nix` itself).
4. Update consumers (madder, dodder, bob, etc.) — these are the load-bearing call sites that would break on attribute path changes. Each consumer would need a coordinated bump.

## Why this isn't urgent

Top-level attributes work fine today. The fork is internally consistent. Pressure only appears if:

- A builder gets proposed to upstream nixpkgs, and the attribute path needs to change at upstream-merge time.
- The fork acquires more builders that reasonably belong in the same parent attrset, and the divergence between flat-and-namespaced becomes confusing.

Filed because the divergence will compound silently. Better to capture the audit now than rediscover it later.

## Out of scope

- Renaming individual builders (e.g. `buildGoApplication` → `buildGoModule`). Names stay; only the parent path moves.
- Upstreaming any of these to NixOS/nixpkgs. Separate concern.

—
:clown: Filed by [Clown](https://github.com/amarbel-llc/clown) on behalf of the user.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515939
