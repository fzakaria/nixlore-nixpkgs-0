From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: disable libcosmicAppHook includeSettings by default
Date: Tue, 28 Oct 2025 12:27:57 +0000
Message-ID: <456211.rc2469398454@nixpkgs.nixlore.dev>
In-Reply-To: <456211.rc2469082581@nixpkgs.nixlore.dev>
References: <456211@nixpkgs.nixlore.dev> <456211.rc2469082581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456211#discussion_r2469398454
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
> @@ -8,6 +8,11 @@
>    nix-update-script,
>    nixosTests,
>  }:
> +let
> +  libcosmicAppHook' = (libcosmicAppHook.__spliced.buildHost or libcosmicAppHook).override {

I believe it has to do with cross-compilation, but I honestly I cannot say with 100% certainty.
It seems that without it, cross compilation for cosmic-applibrary fails due to `libcosmicAppHook` attribute 'hostPlatform' missing on [line 49](https://github.com/NixOS/nixpkgs/blob/34993c0910e0d4c6d396bd382e822eb26f7e0921/pkgs/by-name/li/libcosmicAppHook/package.nix#L49)

I took the override from [cosmic-settings](https://github.com/NixOS/nixpkgs/blob/cf1ce7f9d13ddcff82b73f5aa7393170855a698f/pkgs/by-name/co/cosmic-settings/package.nix#L24), which, I believe, had originated in the external [nixos-cosmic flake](https://github.com/lilyinstarlight/nixos-cosmic/blob/main/pkgs/cosmic-settings/package.nix).
