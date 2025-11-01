From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox: migrate to by-name
Date: Sat, 01 Nov 2025 22:04:13 +0000
Message-ID: <457621.rc2483969585@nixpkgs.nixlore.dev>
In-Reply-To: <457621.patch.47502d47722c@nixpkgs.nixlore.dev>
References: <457621@nixpkgs.nixlore.dev> <457621.patch.47502d47722c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457621#discussion_r2483969585
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox/package.nix b/pkgs/by-name/do/dosbox/package.nix
> @@ -16,6 +17,9 @@
>    makeDesktopItem,
>  }:
>  
> +let
> +  sdl = if stdenv.hostPlatform.isDarwin then SDL else SDL_compat;

`SDL` is currently an alias for `SDL_compat` so this conditional changes nothing.
