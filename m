From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pydicom: add missing pydicom[pixeldata] optdepends
Date: Fri, 31 Oct 2025 05:30:12 +0000
Message-ID: <457143.rc2480205788@nixpkgs.nixlore.dev>
In-Reply-To: <457143.patch.569dba35bb41@nixpkgs.nixlore.dev>
References: <457143@nixpkgs.nixlore.dev> <457143.patch.569dba35bb41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457143#discussion_r2480205788
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
> @@ -46,8 +48,9 @@ buildPythonPackage rec {
> [...]
> -      #pylibjpeg.optional-dependencies.openjpeg # infinite recursion
> -      #pylibjpeg.optional-dependencies.rle # infinite recursion
> +      pylibjpeg
> +      pylibjpeg.optional-dependencies.openjpeg
> +      pylibjpeg.optional-dependencies.rle
>        pylibjpeg-libjpeg
>        gdcm
>      ];

```suggestion
    ]
    ++ pylibjpeg.optional-dependencies.openjpeg
    ++ pylibjpeg.optional-dependencies.rle;
```
