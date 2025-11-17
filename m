From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysdl2: fix tests
Date: Mon, 17 Nov 2025 15:56:56 +0000
Message-ID: <462466.rc2534640405@nixpkgs.nixlore.dev>
In-Reply-To: <462466.patch.1e256c001a82@nixpkgs.nixlore.dev>
References: <462466@nixpkgs.nixlore.dev> <462466.patch.1e256c001a82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462466#discussion_r2534640405
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
> @@ -82,10 +82,9 @@ buildPythonPackage rec {
> [...]
>  
> -    # TODO: Remove once sdl2-compat is updated to 2.32.56
> -    "test_SDL_SetWindowDisplayMode"
> -    "test_SDL_SetWindowFullscreen"
> -    "test_SDL_GetPlatform"
> +    # AssertionError:
> +    # clip: Could not set clip rect SDL_Rect(x=2, y=2, w=0, h=0)
> +    "test_SDL_GetSetClipRect"

Could you create an issue in the upstream `sdl2-compat` repo about this regression?
