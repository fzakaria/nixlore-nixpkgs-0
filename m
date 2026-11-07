From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] versatiles: 5.4.0 -> 5.7.0, add missing dependencies, fix tests on darwin
Date: Sat, 07 Nov 2026 23:30:23 +0000
Message-ID: <584731.rc4504157450@nixpkgs.nixlore.dev>
In-Reply-To: <584731.patch.8edd2b48ecc1@nixpkgs.nixlore.dev>
References: <584731@nixpkgs.nixlore.dev> <584731.patch.8edd2b48ecc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584731#discussion_r4504157450
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
> @@ -1,32 +1,47 @@
> [...]
> -  cargoHash = "sha256-VsinNDQguSnJVO7NkaKQiXFhSVX4qenuP8gv5rlQ4GY=";
> +  cargoHash =
> +    let
> +      hashes = {
> +        "x86_64-linux" = "sha256-rcJIyU9GhUi/T2c6UkwCBurLRFare4miGZAunmBnffQ=";
> +        "aarch64-linux" = "sha256-rcJIyU9GhUi/T2c6UkwCBurLRFare4miGZAunmBnffQ=";
> +        "aarch64-darwin" = "sha256-NyK2UcROa2GaFLVfZuNkwtjOuiXpjNvmA/7sUidTVAA=";
> +      };

I've never seen a package where this was necessary, but it seems to be needed here
