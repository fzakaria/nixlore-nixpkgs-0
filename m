From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyside6: Add numpy support
Date: Tue, 10 Feb 2026 08:33:40 +0000
Message-ID: <488767.rc2786543086@nixpkgs.nixlore.dev>
In-Reply-To: <488767.rc2786452976@nixpkgs.nixlore.dev>
References: <488767@nixpkgs.nixlore.dev> <488767.rc2786452976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488767#discussion_r2786543086
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -118,9 +122,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    shiboken6
> +  ];
>  
> -  cmakeFlags = [ "-DBUILD_TESTS=OFF" ];
> +  cmakeFlags = [
> +    "-DBUILD_TESTS=OFF"
> +    "-DNUMPY_INCLUDE_DIR=${numpy.coreIncludeDir}"
> +  ];

Required for shiboken but not on pyside6 it seems.
