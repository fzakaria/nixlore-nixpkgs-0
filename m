From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 02 Sep 2025 06:15:13 +0000
Message-ID: <433252.rc2315019885@nixpkgs.nixlore.dev>
In-Reply-To: <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2315019885
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -33,8 +34,15 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    # patch does not apply against 7.9+, it was submitted upstream for future
> +    # inclusion: https://github.com/Open-Cascade-SAS/OCCT/pull/683
> +    ./vtk-draw-conditional-glx.patch
>    ];
>  
> +  # This value is overridable with `overrideAttrs` in `passthru`.
> +  env.WITH_VTK = withVtk;

The `env` may not be conventional but attribute override for passthru is a pattern that exists in-tree:

https://github.com/NixOS/nixpkgs/blob/737ce9d1930c58a3c4c52eaeda9cab345ad5826b/pkgs/by-name/gl/glib/package.nix#L352-L357

I wanted to express that this was an option in case `tests.withVtk` is desired on `opencascade-occt_7*`.

BTW are you going to pick up maintainership of `opencascade-occt`? It looks like @amiloradovsky is inactive.
