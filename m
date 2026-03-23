From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-settings-daemon, cosmic-applets: deduplicate internal dependencies
Date: Mon, 23 Mar 2026 11:32:25 +0000
Message-ID: <502494.rc2974471241@nixpkgs.nixlore.dev>
In-Reply-To: <502494.patch.e16110f94595@nixpkgs.nixlore.dev>
References: <502494@nixpkgs.nixlore.dev> <502494.patch.e16110f94595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502494#discussion_r2974471241
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
> @@ -30,7 +30,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  cargoHash = "sha256-FWpfgqPqjbzzv6yaBKx9eq+PHCCQ/TErx+TGWqmXqXA=";
> +  cargoPatches = [
> +    # The lockfile references two different revisions of the same internal repository cosmic-settings,
> +    # which likely is unintentional and currently causing issues with fetchCargoVendor.
> +    # Upstream already resolved this because of a general dependency update, so this can be removed on the
> +    # next update.
> +    ./dedup-cosmic-settings.patch

Is there a reason why there isn't an upstream PR about this?
