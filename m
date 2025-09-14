From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] love2d: add Darwin platform support
Date: Sun, 14 Sep 2025 00:22:21 +0000
Message-ID: <442769.rc2347030776@nixpkgs.nixlore.dev>
In-Reply-To: <442769.patch.9b2345e13285@nixpkgs.nixlore.dev>
References: <442769@nixpkgs.nixlore.dev> <442769.patch.9b2345e13285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442769#discussion_r2347030776
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
> @@ -38,14 +39,14 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
>      SDL2
> -    xorg.libX11 # SDl2 optional depend, for SDL_syswm.h
> -    libGLU
> -    libGL
>      openal
> -    luajit
> +    (if stdenv.isDarwin then lua5_1 else luajit)

Care to add a comment about why this is needed?
