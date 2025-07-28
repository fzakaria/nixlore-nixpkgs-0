From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 02:55:05 +0000
Message-ID: <428972.rc2234495021@nixpkgs.nixlore.dev>
In-Reply-To: <428972.patch.431a97618296@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev> <428972.patch.431a97618296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#discussion_r2234495021
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/unwrapped.nix b/pkgs/applications/display-managers/sddm/unwrapped.nix
> @@ -72,9 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DUID_MIN=1000"
>      "-DUID_MAX=29999"
>  
> -    # we still want to run the DM on VT 7 for the time being, as 1-6 are
> -    # occupied by getties by default
> -    "-DSDDM_INITIAL_VT=7"
> +    "-DSDDM_INITIAL_VT=1"

nit: Would like to see this dropped, as it’s redundant to the default of many years, and also suggests that you could simply adjust it here (which would break the NixOS module). We shouldn’t have been setting this in the first place.
