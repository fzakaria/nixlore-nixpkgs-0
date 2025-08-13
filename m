From: "heichro" <heichro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Wed, 13 Aug 2025 19:34:34 +0000
Message-ID: <428670.rc2274425174@nixpkgs.nixlore.dev>
In-Reply-To: <428670.rc2264702009@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.rc2264702009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2274425174
X-GitHub-Login: heichro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-workforce-840-series/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    done
> +
> +    runHook postUnpack
> +  '';
> +
> +  patches = [
> +    ./eps_raster_print-cast.patch
> +    ./include-raster-helper.patch

Both patches fix errors that occur when building with GCC 14.

- `eps_raster_print-cast.patch` fixes `error: passing argument 5 of ‘eps_raster_print’ from incompatible pointer type` in file `raster_to_epson.c`

- `include-raster-helper.patch` fixes `error: implicit declaration of function` in files `pagemanager.c` and `raster_to_epson.c`

Are there any guidelines for naming patches? A preferred naming scheme?

Is a comment with the above explanations about the patches in the derivation above the section `patches = [...]` okay? Or is a comment in the respective `.patch` file better? I guess it's a matter of taste.

I am currently unaware of whether and where the patches can be fetched from. Therefore, they are added to the Nixpkgs repository (the same patches are used by the `epson-workforce-635-nx625-series` package, which is where they come from).
