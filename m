From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysdl2: fix failing video test
Date: Tue, 10 Feb 2026 13:18:44 +0000
Message-ID: <483841.rc2787916928@nixpkgs.nixlore.dev>
In-Reply-To: <483841.patch.83d2bf57bfe2@nixpkgs.nixlore.dev>
References: <483841@nixpkgs.nixlore.dev> <483841.patch.83d2bf57bfe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483841#discussion_r2787916928
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
> @@ -85,6 +85,10 @@ buildPythonPackage rec {
>      # AssertionError:
>      # clip: Could not set clip rect SDL_Rect(x=2, y=2, w=0, h=0)
>      "test_SDL_GetSetClipRect"
> +
> +    # AssertionError: That operation is not supported
> +    "test_SDL_GetSetWindowMouseRect"
> +    "test_sdl2ext_video"

`test_sdl2ext_video` doesn't fail for me on x86_64-linux. Are you sure it is not platform specific ?
