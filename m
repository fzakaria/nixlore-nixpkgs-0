From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: drop
Date: Sat, 06 Sep 2025 15:54:11 +0000
Message-ID: <440400.rc2327771118@nixpkgs.nixlore.dev>
In-Reply-To: <440400.rc2327745650@nixpkgs.nixlore.dev>
References: <440400@nixpkgs.nixlore.dev> <440400.rc2327745650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440400#discussion_r2327771118
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -139,13 +122,7 @@ in
> [...]
> -          if stdenv.buildPlatform.isAarch32 then
> -            bb.packages.ghc8107Binary
> -          # No suitable bindists for powerpc64le
> -          else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
> -            bb.packages.ghc902
> -          else
> -            bb.packages.ghc902Binary;
> +          if stdenv.buildPlatform.isAarch32 then bb.packages.ghc8107Binary else bb.packages.ghc902Binary;

> I did not bother verifying my bootstrap hack with 8.10.7, so this will presumably get broken for lack of NCG or working LLVM, and anyway it only covers bootstrap of versions that are due for removal. 

I think 8.10.7 can only be dropped if we drop AArch32 support entirely.

> (I doubt anyone is doing native builds for AArch32 these days anyway. It was broken on the Nix side for a while and nobody noticed.)

Yeah, that's the part I have no idea of. If we all agree that we can drop native AArch32 support, then we can drop 8.10.7 bindist and 9.2.8 from source, too.
