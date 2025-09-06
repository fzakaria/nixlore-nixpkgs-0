From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sat, 06 Sep 2025 10:57:43 +0000
Message-ID: <440410.rc2326942298@nixpkgs.nixlore.dev>
In-Reply-To: <440410.rc2325530557@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev> <440410.rc2325530557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#discussion_r2326942298
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -242,16 +224,16 @@ in
> [...]
> -            bb.packages.ghc963
> +            bb.packages.ghc967
>            else if stdenv.buildPlatform.isDarwin then
>              # it seems like the GHC 9.6.* bindists are built with a different
>              # toolchain than we are using (which I'm guessing from the fact
>              # that 9.6.4 bindists pass linker flags our ld doesn't support).
>              # With both 9.6.3 and 9.6.4 binary it is impossible to link against
>              # the clock package (probably a hsc2hs problem).

> I am trying to do GHC 9.10.2 on GHC 9.6.7 bindist now to see whether things might have changed.

This seems to have worked, I was able to build `haskell.compiler.ghc9102` locally this way via bindist bootstrap on darwin.
