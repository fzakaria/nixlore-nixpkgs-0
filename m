From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-modules/generic-builder: move logic to higher scope
Date: Mon, 03 Aug 2026 13:14:05 +0000
Message-ID: <546701.rc3704164679@nixpkgs.nixlore.dev>
In-Reply-To: <546701.rc3669065284@nixpkgs.nixlore.dev>
References: <546701@nixpkgs.nixlore.dev> <546701.rc3669065284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546701#discussion_r3704164679
X-GitHub-Login: sternenseemann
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

These are extremely mechanical optimizations that majorly hurt readability and maintainability if applied which kind of sounds to me like the interpreter should be doing this. (I think should be possible to be implemented using an expr transform in theory of course a question if this ends up being faster with the AST traversal architecture of C++ Nix.)
