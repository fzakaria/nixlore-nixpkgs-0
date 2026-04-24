From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Fri, 24 Apr 2026 14:10:52 +0000
Message-ID: <511524.rc3138248149@nixpkgs.nixlore.dev>
In-Reply-To: <511524.rc3137725277@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev> <511524.rc3137725277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3138248149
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

I anticipate the limit may organically catch up — it's been raised several times. A straightforward zstd pass on oleans would fit, though Hydra already compresses NARs with xz so the effective savings are less clear. I explored squashfs-packaged outputs in a fork but that excludes darwin and adds substantial patching to lean4. Happy to open a follow-up if per-artifact compression is considered appropriate.
