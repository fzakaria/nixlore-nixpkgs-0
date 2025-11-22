From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9141: init at 9.14.1
Date: Sat, 22 Nov 2025 12:08:22 +0000
Message-ID: <463978.rc2553107096@nixpkgs.nixlore.dev>
In-Reply-To: <463978.patch.965405278906@nixpkgs.nixlore.dev>
References: <463978@nixpkgs.nixlore.dev> <463978.patch.965405278906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463978#discussion_r2553107096
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
> @@ -0,0 +1,137 @@
> [...]
> +  newtype-generics = warnAfterVersion "0.6.2" (doJailbreak super.newtype-generics);
> +
> +  # Test failure because of GHC bug:
> +  #   https://gitlab.haskell.org/ghc/ghc/-/issues/25937
> +  #   https://github.com/sol/interpolate/issues/20
> +  interpolate =
> +    assert super.ghc.version == "9.14.1";
> +    dontCheck super.interpolate;

It looks like GHC 9.14 already contains the fix for that.
