From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.botan-low: Enable testcases again
Date: Fri, 09 Jan 2026 17:53:11 +0000
Message-ID: <472498.rc2677096447@nixpkgs.nixlore.dev>
In-Reply-To: <472498.rc2676572474@nixpkgs.nixlore.dev>
References: <472498@nixpkgs.nixlore.dev> <472498.rc2676572474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472498#discussion_r2677096447
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
> @@ -124,3 +124,19 @@ self: super:
>    # android is not currently allowed as 'supported-platforms' by hackage2nix
>    android-activity = unmarkBroken super.android-activity;
>  }
> +// lib.optionalAttrs (with pkgs.stdenv.hostPlatform; isAarch && isLinux) {

Yeah I just copy-pasted the isAarch from the Android-related declarations above, maybe we should also remove it from there?
