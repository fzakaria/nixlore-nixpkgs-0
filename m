From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: drop
Date: Sat, 06 Sep 2025 19:03:39 +0000
Message-ID: <440400.rc2328234316@nixpkgs.nixlore.dev>
In-Reply-To: <440400.rc2327745650@nixpkgs.nixlore.dev>
References: <440400@nixpkgs.nixlore.dev> <440400.rc2327745650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440400#discussion_r2328234316
X-GitHub-Login: emilazy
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

Seems sensible to me. Might as well just drop 8.10 entirely? Which should probably be done after dropping the 9.0 source build, as there’s no point running a build to verify a bootstrap chain for a compiler due for removal anyway.

This is so hard to keep track of, you guys should discover the joys of PRs that delete > 6,000 lines all at once.
