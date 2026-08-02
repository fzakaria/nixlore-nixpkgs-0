From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-modules/generic-builder: move logic to higher scope
Date: Sun, 02 Aug 2026 09:38:22 +0000
Message-ID: <546701.rc3698581224@nixpkgs.nixlore.dev>
In-Reply-To: <546701.rc3669065284@nixpkgs.nixlore.dev>
References: <546701@nixpkgs.nixlore.dev> <546701.rc3669065284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546701#discussion_r3698581224
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -209,10 +209,38 @@ let
> [...]
> +
> +  enableExternalInterpreterDefault =
> +    isCross && crossSupport.canProxyTH && crossSupport.needsExternalInterpreterSetup;
>  in
>  {
>    pname,
> -  dontStrip ? stdenv.hostPlatform.isGhcjs,
> +  dontStrip ? dontStripDefault,

I think my own line is between "moving existing indirections around" and "creating new indirections". The former is OK, the latter is not.

Some very common prefixes can be omitted (like lib, stdenv, etc.) - fine. Some existing definitions of things can be moved to a different location - I need to look this thing up anyway, when I encounter it and most likely the existing position is not right next to the code using it anyway. Fine.

But having to scroll / jump all the time when looking at default values (for example! there are other cases in here where the same applies), when I didn't have to do it before? You'd need really good arguments to make that change. I don't see them, yet.
