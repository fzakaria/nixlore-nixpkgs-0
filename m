From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ml-dtypes: 0.5.4 -> 0.6.0
Date: Sun, 16 Aug 2026 18:44:28 +0000
Message-ID: <552337.rc3792548551@nixpkgs.nixlore.dev>
In-Reply-To: <552337.rc3783420296@nixpkgs.nixlore.dev>
References: <552337@nixpkgs.nixlore.dev> <552337.rc3783420296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552337#discussion_r3792548551
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
> @@ -55,21 +47,19 @@ buildPythonPackage rec {
>    ];
>  
>    preCheck = ''
> -    # remove src module, so tests use the installed module instead
> -    mv ./ml_dtypes/tests ./tests
> -    rm -rf ./ml_dtypes
> +    rm ml_dtypes/__init__.py

It's the usual "Python will import the package from the working directory instead of from the installed files" situation.
Here we cannot `rm -rf ml_dtypes` as the tests are nested under it.
