From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.hasql-transaction: 1.2.2 -> 1.2.3.1
Date: Mon, 28 Sep 2026 14:08:31 +0000
Message-ID: <567888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567888
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the `hasql-mapping` / `ihp` / `ihp-ide` failures reported for #521260.

## Diagnosis

`haskellPackages.ihp` ([build 345742463](https://hydra.nixos.org/build/345742463)) and `haskellPackages.ihp-ide` ([build 345742537](https://hydra.nixos.org/build/345742537)) are `DependencyFailed`, not `Failed` — no IHP module is ever compiled. Both have a single failed build step, `hasql-mapping-0.1.1.0` ([build 345741843](https://hydra.nixos.org/build/345741843)), which dies at configure time:
```
Configuring hasql-mapping-0.1.1.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hasql-transaction >=1.2.3 && <1.3
```
`hasql-mapping` is not in Stackage, so nixpkgs tracks Hackage latest for it. `hasql-mapping` 0.1.0.2 did not depend on `hasql-transaction` at all; 0.1.1.0 added the `Hasql.Mapping.IsTransaction` module and with it the `^>= 1.2.3` bound. Stackage Nightly 2026-09-13 still pins `hasql-transaction == 1.2.2`, so the two are now incompatible within the package set.

## Fix

Point the default `hasql-transaction` at the already-present `hasql-transaction_1_2_3_1` attribute, and give that attribute the same `dontCheck` the rest of the hasql stack has (its test suite needs a live PostgreSQL via `testcontainers-postgresql`).

No `hackage-packages.nix` regeneration and no new `extra-packages` entry are needed — `hasql-transaction_1_2_3_1` already exists in the package set.

Current Stackage Nightly has since moved to `hasql-transaction` 1.2.3.1, so this override can be dropped at the next Stackage bump. The comment says so.

## Compatibility

- `hasql-transaction` 1.2.3.1's library stanza wants `hasql >= 1.10 && < 1.11 || >= 2.0 && < 2.1`, which is satisfied by the pinned `hasql` 1.10.3.7.
- I checked all 25 reverse dependencies of `hasql-transaction` in `hackage-packages.nix`. Every one accepts 1.2.3.1 except `hasql-mover` (`>= 1.0 && < 1.2`), which already cannot accept the current 1.2.2 either, so it is unaffected by this change.
- `postgrest` is unaffected: it pins `hasql-transaction_1_2_1` inside its own scoped overlay in `configuration-common.nix`.

Verified by evaluation against this branch:
```
hasql-transaction            1.2.3.1   (doCheck = false)
hasql-mapping     0.1.1.0 -> 1.2.3.1
postgrest         16.4    -> 1.2.1
```
`hasql-transaction`, `hasql-mapping`, `ihp`, `ihp-ide`, `postgrest`, `rel8`, `hasql-migration`, `hasql-cursor-query`, `hasql-cursor-transaction` and `mallard` all instantiate.

## Things done

- Built on platform(s): only `nix-instantiate` locally (aarch64-darwin); leaving the actual builds to Hydra on `haskell-updates`.
- Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`: no
- Tested basic functionality of all binary files (usually in `./result/bin/`): n/a
- Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @sternenseemann @maralorn — targeting `haskell-updates` as per the Haskell package set workflow.

---

**Automation disclosure** ([Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)): the diagnosis, the change, and this pull request summary were produced with the assistance of Haskell Agent (gpt-6-sol) and Claude Code (Claude Opus 5). The commit carries the corresponding `Assisted-by:` trailers. I have reviewed the change and the reasoning above myself and am accountable for it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567888
base-commit: 66b58b433755fdd84b75843759fd2e969b869e10
