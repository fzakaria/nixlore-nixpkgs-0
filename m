From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leanPackages: own toolchain, lake --packages, Hydra visibility, manual
Date: Wed, 01 Apr 2026 13:29:19 +0000
Message-ID: <505174.rc3022118463@nixpkgs.nixlore.dev>
In-Reply-To: <505174.rc3021992059@nixpkgs.nixlore.dev>
References: <505174@nixpkgs.nixlore.dev> <505174.rc3021992059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505174#discussion_r3022118463
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/lean4.section.md b/doc/languages-frameworks/lean4.section.md
> @@ -0,0 +1,51 @@
> [...]
> +  leanDeps = with leanPackages; [ mathlib ];
> +  lakeHash = null; # all deps nix-managed; set to lib.fakeHash for Lake-managed deps
> +}
> +```
> +
> +Dependencies are declared in the lakefile for Lake and in the nix expression for nix. `leanDeps` provides nix-managed libraries whose `.olean` files — the default build artifact of the Lake library facet — are reused without recompilation. `buildLakePackage` injects them via `lake --packages`, which takes precedence over Lake's own dependency resolution, producing a hermetic build.
> +
> +Sui generis among nixpkgs builders, `buildLakePackage` supports heterogeneous dependency resolution: nix-managed dependencies via `leanDeps` and Lake-managed dependencies via `lakeHash` compose in the same derivation. Setting `lakeHash = lib.fakeHash` and building will report the expected hash for a fixed-output derivation that pins what Lake would normally fetch. Nix-managed dependencies take precedence by name and are excluded from the fixed-output fetch — so moving a dependency from `lakeHash` to `leanDeps` will change the expected hash — providing an on-ramp for projects to incrementally adopt nix-managed libraries. Setting `lakeHash = null` (the default) declares that all dependencies are nix-managed and no fixed-output fetch is performed during the build.

Good point — Python does mix wheel and source formats, though I think the distinction here is slightly different: `buildPythonPackage` uses a single resolution mechanism (all deps are nix-packaged via `python3Packages`), while `buildLakePackage` composes two independent resolution paths where moving a dependency from `lakeHash` to `leanDeps` changes the FOD hash. Happy to qualify the wording if you think "sui generis" overstates it.
