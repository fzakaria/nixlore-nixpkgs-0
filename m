From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] python2Packages: nuke down to 4 packages
Date: Wed, 14 Jan 2026 23:34:35 +0000
Message-ID: <479971.rc2692435703@nixpkgs.nixlore.dev>
In-Reply-To: <479971.patch.d9e4a7913e6c@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev> <479971.patch.d9e4a7913e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971#discussion_r2692435703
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

I'm not sure why we "mark it disabled" instead of adding a throw, but I see it for other packages, I will research after this review.
