From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.botan-low: Enable testcases again
Date: Fri, 09 Jan 2026 15:15:41 +0000
Message-ID: <472498.rc2676572474@nixpkgs.nixlore.dev>
In-Reply-To: <472498.patch.c9762683de4f@nixpkgs.nixlore.dev>
References: <472498@nixpkgs.nixlore.dev> <472498.patch.c9762683de4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472498#discussion_r2676572474
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
> @@ -124,3 +124,19 @@ self: super:
>    # android is not currently allowed as 'supported-platforms' by hackage2nix
>    android-activity = unmarkBroken super.android-activity;
>  }
> +// lib.optionalAttrs (with pkgs.stdenv.hostPlatform; isAarch && isLinux) {

`isAarch` is redundant since this file's inclusion is already gated on that. Is this really a linux specific problem? Or do we know that M1, M2 have the necessary extension and should rather use `!isDarwin`?
