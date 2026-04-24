From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Fri, 24 Apr 2026 12:39:15 +0000
Message-ID: <511524.rc3137725277@nixpkgs.nixlore.dev>
In-Reply-To: <511524.patch.d63d353258b2@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev> <511524.patch.d63d353258b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3137725277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/mathlib/default.nix b/pkgs/development/lean-modules/mathlib/default.nix
> @@ -44,6 +45,10 @@ buildLakePackage {
>      description = "Mathematical library for Lean 4";
>      homepage = "https://github.com/leanprover-community/mathlib4";
>      license = lib.licenses.asl20;
> +    # Output exceeds Hydra's 4 GiB NAR size limit. Oleans compress well with

I do not think that the hydra output size limit will be raised for this. Why not compress the well compressable files in nix with zstd? Lets do that in another PR though.
