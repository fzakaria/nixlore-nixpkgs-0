From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 13 Oct 2025 15:43:22 +0000
Message-ID: <445672.rc2426707459@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2426271564@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2426271564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2426707459
X-GitHub-Login: alexfmpe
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

I think it's more confusing if I pass in one iserv-proxy from the outside then grab the other inside - I wired things wrong once before because of that.
I also somewhat suspect the actual correct semantics is to have iserv-proxy handled outside of the "real package set": ~https://github.com/NixOS/nixpkgs/pull/445672/#discussion_r2409411922~ https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2409411922
