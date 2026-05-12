From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flint: 3.4.0 -> 3.5.0
Date: Tue, 12 May 2026 09:26:50 +0000
Message-ID: <513976.rc3225247180@nixpkgs.nixlore.dev>
In-Reply-To: <513976.rc3224768948@nixpkgs.nixlore.dev>
References: <513976@nixpkgs.nixlore.dev> <513976.rc3224768948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513976#discussion_r3225247180
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -131,9 +132,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    };
> +    flintStatic =
> +      (pkgsStatic.flint.override {
> +        withBlas = true; # Some functions used by Graphest require BLAS
> +      }).overrideAttrs
> +        (
> +          finalAttrs: previousAttrs: {
> +            version = "3.4.0";

It seems that pinning the version isn't necessary. Could you check if graphest still builds on your end?
