From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imake: fix for structuredAttrs
Date: Sun, 14 Dec 2025 15:10:07 +0000
Message-ID: <470742.rc2617229222@nixpkgs.nixlore.dev>
In-Reply-To: <470742.patch.e274e608ca66@nixpkgs.nixlore.dev>
References: <470742@nixpkgs.nixlore.dev> <470742.patch.e274e608ca66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470742#discussion_r2617229222
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imake/package.nix b/pkgs/by-name/im/imake/package.nix
> @@ -64,14 +64,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    preInstall = ''
>      mkdir -p $out/lib/X11/config
>      ln -s ${xorg-cf-files}/lib/X11/config/* $out/lib/X11/config
>    '';
>  
> -  inherit tradcpp xorg-cf-files;
>    setupHook = ./setup-hook.sh;

Sorry for the piecemeal feedback.

I think we should not rely on environment variable based substitution here (that's the whole stupidity of `substituteAll`).

Let's do `setupHook = replaceVars ...` to make this replacement explicit. That way we don't need to set `tradcpp` as an environment variable, but can just pass it to replaceVars.
