From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Fix cross compilation for gdalMinimal
Date: Mon, 24 Aug 2026 18:10:40 +0000
Message-ID: <554878.rc3846190294@nixpkgs.nixlore.dev>
In-Reply-To: <554878.patch.58af126efab1@nixpkgs.nixlore.dev>
References: <554878@nixpkgs.nixlore.dev> <554878.patch.58af126efab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554878#discussion_r3846190294
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
> @@ -139,6 +140,10 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DCMAKE_CROSSCOMPILING_EMULATOR=${stdenv.hostPlatform.emulator buildPackages}"
>    ];
>  
> +  depsBuildBuild = [
> +    buildPackages.python3
> +    buildPackages.python3Packages.numpy
> +  ];

```suggestion
  nativeBuildInputs = [
    buildPackages.python3.withPackages (ps: [ ps.numpy ])
  ];
```
Couple issues here:
* depsBuildBuild is a strange attribute to be using - I'm guessing you just care about python's "host" platform here, and not its "target" platform (which shouldn't be relevant as it is not a compiler). So what you probably want is nativeBuildInputs (i.e. depsBuildHost).
* I'm guessing you added numpy here so it's importable by this build system python, right? I think the more accurate way to do this is using withPackages.
