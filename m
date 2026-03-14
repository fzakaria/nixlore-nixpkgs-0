From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Sat, 14 Mar 2026 05:08:54 +0000
Message-ID: <497946.c4059570003@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4059570003
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reading through the changes.

**Build time:** ofborg built the full ecosystem on both x86_64-linux and aarch64-linux without issue ([logs](https://logs.ofborg.org/?key=nixos/nixpkgs.497946)). Build time is in the same range as Firefox or GHC — not exceptional for Hydra. The store footprint is nontrivial but .olean files are structured compiler state (similar to GHC's .hi files) and compress well under xz; the download size from cache.nixos.org is what end users actually see.

**On `lake exe cache get`:** The .olean files *are* the artefact — compiled interfaces that every downstream project imports. `lake exe cache get` fetches them from Azure; `nix build` fetches them from cache.nixos.org. Same function, but the nix path is source-verifiable. Relying on an external cache hash would defeat the purpose of packaging in nixpkgs.

The intended audience is researchers who want `nix develop` to give them lean4 + mathlib — reproducible, no Reservoir dependency, works on a department machine. The [test](https://github.com/NixOS/nixpkgs/pull/497946/changes/bb22f847cc52455e3e5f2859e7bb154c9b95ef15) is ~10 lines of Lean and ~20 lines of Nix. `leanPackages.overrideScope` lets you swap in a custom lean4 without touching anything else — useful for compiler development or testing patches against the full mathlib tree.

**Extension:** CSLib depends only on mathlib, has a v4.28.0 tag — about 20 lines. The builder supports `leanDeps` for binary-cached packages, `lakeHash` for ad-hoc git dependencies (like buildGoModule's `vendorHash`), and mixed mode. Expansion would be demand-driven; the infrastructure also makes it straightforward for communities to maintain their own package sets or binary caches outside nixpkgs — e.g. a user repository for reproducible academic publishing artefacts, user-driven libraries, or pseudo-LTS pins, without depending on Reservoir or upstream release infrastructure.

Nix already provides content-addressed storage, binary caching, and hash-based invalidation — infrastructure that Lake's cache layer is [independently rebuilding](https://leanprover-community.github.io/archive/stream/287929-mathlib4/topic/lean-cache.3A.20lake.20exe.20cache.20rewrite.html). Letting lean4 core developers focus on type theory while distribution is handled by purpose-built packaging infrastructure seems like a reasonable division of labor.
