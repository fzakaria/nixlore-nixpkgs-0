From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Sat, 21 Mar 2026 21:45:41 +0000
Message-ID: <497946.c4104507217@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4104507217
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

Will switch to `lndir` and drop the `lib.platforms.all` fallback. Setup hooks work in both `nix-shell` and `nix develop` — same stdenv machinery.

On fine-grained derivations: the old `buildLeanPackage.nix` that shipped in lean4 used per-module derivations with IFD and `unsafeDiscardStringContext` to discover the import graph at eval time. Ullrich maintained it for five years and [removed it](https://github.com/leanprover/lean4/commit/535435955b482176e8d62a54deebcacdec0827db) in 2025. Per-compilation-unit derivations amount to reimplementing the build system in a fairly esoteric use of the Nix language — `crate2nix` is the cautionary example on the Rust side. We let Lake handle module compilation and use Nix for package-level boundaries.

`fetchLakeDeps` follows the standard FOD pattern (`fetchCargoVendor`, `fetchNpmDeps`). The nix-packaged mode (`leanDeps`) is the additional capability — building mathlib from source is prohibitively expensive for most users at this point, and the dependency tree is small enough to curate without scaling into haskellPackages territory. The FOD path exists for end users who want Hydra-cached mathlib but shouldn't need to package every transitive dependency to get started. For nixpkgs itself the expectation is to package dependencies explicitly, with automated tooling as the set grows.

Happy to write a manual piece as a follow-up, and to set up a community overlay for dev workflows with incremental builds.
