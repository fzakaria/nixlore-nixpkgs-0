From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Tue, 25 Nov 2025 11:36:41 +0000
Message-ID: <445672.rc2559665160@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2559651584@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2559651584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2559665160
X-GitHub-Login: sternenseemann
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

Hm though this does not work with the inline overrides and `symlinkJoin` too well, ideally we'd add that to the package set probably.
