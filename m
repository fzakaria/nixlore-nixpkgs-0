From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ogre-next: add darwin support
Date: Thu, 19 Mar 2026 21:38:04 +0000
Message-ID: <501202.rc2962842931@nixpkgs.nixlore.dev>
In-Reply-To: <501202.patch.68101fd57b70@nixpkgs.nixlore.dev>
References: <501202@nixpkgs.nixlore.dev> <501202.patch.68101fd57b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501202#discussion_r2962842931
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/og/ogre-next/package.nix b/pkgs/by-name/og/ogre-next/package.nix
> @@ -73,18 +103,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    meta = {
>      description = "3D Object-Oriented Graphics Rendering Engine";
>      homepage = "https://www.ogre3d.org/";
>      maintainers = with lib.maintainers; [
>        marcin-serwin
>      ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.unix;

Not sure if we want to put `unix` here since it implies it also works on BSDs, Redox, etc. and this seems to rely on linux and darwin specific things. I would change it to `linux ++ darwin`.
