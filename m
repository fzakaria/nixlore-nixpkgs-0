From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.xarray: add pytest-xdist to speed up tests by 2x
Date: Tue, 23 Jun 2026 16:09:25 +0000
Message-ID: <534526.rc3461194468@nixpkgs.nixlore.dev>
In-Reply-To: <534526.patch.0515e4e0f144@nixpkgs.nixlore.dev>
References: <534526@nixpkgs.nixlore.dev> <534526.patch.0515e4e0f144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534526#discussion_r3461194468
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
> @@ -98,8 +99,14 @@ buildPythonPackage (finalAttrs: {
>        accel ++ io ++ etc ++ parallel ++ viz;
>    };
>  
> +  preCheck = ''
> +    # tests become flaky with to many cores
> +    export NIX_BUILD_CORES=$((NIX_BUILD_CORES > 8 ? 8 : NIX_BUILD_CORES))

Looks good I guess, thanks.
