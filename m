From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-settings-daemon, cosmic-applets: deduplicate internal dependencies
Date: Mon, 23 Mar 2026 12:57:47 +0000
Message-ID: <502494.rc2974877224@nixpkgs.nixlore.dev>
In-Reply-To: <502494.rc2974471241@nixpkgs.nixlore.dev>
References: <502494@nixpkgs.nixlore.dev> <502494.rc2974471241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502494#discussion_r2974877224
X-GitHub-Login: niklaskorz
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

We can theoretically bump cosmic-applets to `1.0.8-unstable-2026-03-03` (which is pretty much identical to patching in the referenced commit), but I don't think that would be preferable to this less invasive revision change.
