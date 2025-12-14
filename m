From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imake: fix for structuredAttrs
Date: Sun, 14 Dec 2025 15:00:53 +0000
Message-ID: <470742.rc2617216255@nixpkgs.nixlore.dev>
In-Reply-To: <470742.patch.e274e608ca66@nixpkgs.nixlore.dev>
References: <470742@nixpkgs.nixlore.dev> <470742.patch.e274e608ca66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470742#discussion_r2617216255
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imake/package.nix b/pkgs/by-name/im/imake/package.nix
> @@ -64,14 +64,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    preInstall = ''
>      mkdir -p $out/lib/X11/config
>      ln -s ${xorg-cf-files}/lib/X11/config/* $out/lib/X11/config
>    '';
>  
> -  inherit tradcpp xorg-cf-files;
> +  inherit xorg-cf-files;

Does the fact that `xorg-cf-files` does not need to be adjusted mean that it's actually unused, at least via `inherit`?
