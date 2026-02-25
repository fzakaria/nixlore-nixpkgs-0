From: "tumic0" <tumic0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpxsee: 15.10 -> 15.11
Date: Wed, 25 Feb 2026 23:49:19 +0000
Message-ID: <493859.rc2856070516@nixpkgs.nixlore.dev>
In-Reply-To: <493859.rc2851860348@nixpkgs.nixlore.dev>
References: <493859@nixpkgs.nixlore.dev> <493859.rc2851860348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493859#discussion_r2856070516
X-GitHub-Login: tumic0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpxsee/package.nix b/pkgs/by-name/gp/gpxsee/package.nix
> @@ -38,10 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
>      qtWrapperArgs+=(''${gappsWrapperArgs[@]})
>    '';
>  
> -  preConfigure = ''
> -    lrelease gpxsee.pro

Try using `lrelease-pro` instead of `lrelease`, that's the preferred method for Qt6 (see `lrelease -help` for more info). On my systems `lrelease` still works on the project files, but maybe NixOS compiles Qt6 in another way (without deprecated stuff/options?).
