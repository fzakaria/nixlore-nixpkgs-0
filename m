From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: don't use external interpreter by default in ghcjs
Date: Mon, 16 Feb 2026 08:41:32 +0000
Message-ID: <490294.rc2811251088@nixpkgs.nixlore.dev>
In-Reply-To: <490294.rc2806981716@nixpkgs.nixlore.dev>
References: <490294@nixpkgs.nixlore.dev> <490294.rc2806981716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490294#discussion_r2811251088
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -259,7 +259,7 @@ in
>    # this metadata is far from complete in nixpkgs.
>    __onlyPropagateKnownPkgConfigModules ? false,
>  
> -  enableExternalInterpreter ? isCross && crossSupport.canProxyTH,
> +  enableExternalInterpreter ? isCross && crossSupport.canProxyTH && !stdenv.hostPlatform.isGhcjs,

I think the name is fine - it's related to the `-fexternal-interpreter` flag we set.

I do think we need a code comment here to explain why `ghcjs` does not need this, though.
