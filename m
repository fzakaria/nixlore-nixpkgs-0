From: "heichro" <heichro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Wed, 13 Aug 2025 19:34:38 +0000
Message-ID: <428670.rc2274425368@nixpkgs.nixlore.dev>
In-Reply-To: <428670.rc2264702202@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.rc2264702202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2274425368
X-GitHub-Login: heichro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-workforce-840-series/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +  patches = [
> +    ./eps_raster_print-cast.patch
> +    ./include-raster-helper.patch
> +  ];
> +
> +  preConfigure = ''
> +    chmod u+x configure

I don't know. All I can say is: When I started developing this derivation, I based it on the `.spec` file of the rpm package, the `PKGBUILD` of the AUR package, and, to a large extent, the nixpkgs derivation `pkgs/by-name/ep/epson-workforce-635-nx625-series`. I adopted the `preConfigure` part from the latter and never questioned it.

But it seems that it's not necessary at all. If I leave it out, the derivation still builds.

So that part will be removed.
