From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.snuggs: migrate to pyproject
Date: Thu, 16 Jul 2026 08:33:27 +0000
Message-ID: <538797.rc3593854158@nixpkgs.nixlore.dev>
In-Reply-To: <538797.patch.862c515c13e6@nixpkgs.nixlore.dev>
References: <538797@nixpkgs.nixlore.dev> <538797.patch.862c515c13e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538797#discussion_r3593854158
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snuggs/default.nix b/pkgs/development/python-modules/snuggs/default.nix
> @@ -5,24 +5,27 @@
> [...]
> -    sha256 = "1p3lh9s2ylsnrzbs931y2vn7mp2y2xskgqmh767c9l1a33shfgwf";
> +    tag = finalAttrs.version;
> +    hash = "sha256-jj8H9Rgq0MSOObDiN3UXXtx67BY+jKTXz1ZTL3SCdNw=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    patches = [

Would you mind dropping this patch and the then-unused `fetchpatch` argument? With the current nixpkgs dependency set, the three tests marked here are all XPASS. I rebuilt the package without the patch and got 36 passed and 1 xpassed, compared with 33 passed and 4 xpassed with it.
