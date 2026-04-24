From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Fri, 24 Apr 2026 18:54:11 +0000
Message-ID: <511524.rc3139720884@nixpkgs.nixlore.dev>
In-Reply-To: <511524.rc3137725277@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev> <511524.rc3137725277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3139720884
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/mathlib/default.nix b/pkgs/development/lean-modules/mathlib/default.nix
> @@ -44,6 +45,10 @@ buildLakePackage {
>      description = "Mathematical library for Lean 4";
>      homepage = "https://github.com/leanprover-community/mathlib4";
>      license = lib.licenses.asl20;
> +    # Output exceeds Hydra's 4 GiB NAR size limit. Oleans compress well with

Done in the latest commit — the archive derivation compresses the output with xz in `postInstall` and the user-facing mathlib decompresses transparently.
