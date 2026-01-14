From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] python2Packages: nuke down to 4 packages
Date: Wed, 14 Jan 2026 23:49:50 +0000
Message-ID: <479971.rc2692468483@nixpkgs.nixlore.dev>
In-Reply-To: <479971.rc2692435703@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev> <479971.rc2692435703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971#discussion_r2692468483
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
> @@ -47,11 +47,7 @@ with super;
> [...]
>    pluggy = callPackage ../development/python2-modules/pluggy { };
>  
> -  pycairo = callPackage ../development/python2-modules/pycairo {
> -    inherit (pkgs.buildPackages) meson;
> -  };
> -
> -  pyparsing = callPackage ../development/python2-modules/pyparsing { };
> +  pyparsing = disabled super.pyparsing;

Oh I'm guessing because we don't have scoped aliases to python2 and python3 separately, so a throw would disallow using the python3 version.
Edit: I'm just reading the matrix discussion and found out the reason, feel free to ignore most of the nits if the whole python2 packages is going to be throwing.
