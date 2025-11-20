From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Thu, 20 Nov 2025 16:28:17 +0000
Message-ID: <461163.rc2546762383@nixpkgs.nixlore.dev>
In-Reply-To: <461163.rc2534622236@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev> <461163.rc2534622236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2546762383
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spirv-cross/package.nix b/pkgs/by-name/sp/spirv-cross/package.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
>      python3
>    ];
>  
> -  cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [
> +  cmakeFlags = lib.optionals stdenv.hostPlatform.isUnix [

I think it's preferable to avoid the override and just wait until the fix lands. If you urgently need the package to work on darwin you can always apply the override in your private overlay.
