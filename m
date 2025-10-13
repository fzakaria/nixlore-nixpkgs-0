From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 13 Oct 2025 12:54:56 +0000
Message-ID: <445672.rc2426271564@nixpkgs.nixlore.dev>
In-Reply-To: <445672.r3331480996@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.r3331480996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2426271564
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -49,14 +49,18 @@ let
> [...]
>        ghc
>        ghcWithHoogle
>        ghcWithPackages
>        ;
> +    iserv-proxy = {
> +      build = buildHaskellPackages.iserv-proxy;
> +      host = self.iserv-proxy;
> +    };

I find this thing a bit odd, why not use `buildHaskellPackages.iserv-proxy` in `generic-builder.nix`? It's already passed in anyway.
