From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: drop
Date: Sat, 06 Sep 2025 15:43:36 +0000
Message-ID: <440400.rc2327745650@nixpkgs.nixlore.dev>
In-Reply-To: <440400.patch.b138d0aec792@nixpkgs.nixlore.dev>
References: <440400@nixpkgs.nixlore.dev> <440400.patch.b138d0aec792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440400#discussion_r2327745650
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

`ghc8107Binary` should probably be dropped, too – I did not bother verifying my bootstrap hack with 8.10.7, so this will presumably get broken for lack of NCG or working LLVM, and anyway it only covers bootstrap of versions that are due for removal. Out of scope for this PR, of course, and maybe the fix is just… drop `ghc8107` and `ghc928` in general.

(I doubt anyone is doing native builds for AArch32 these days anyway. It was broken on the Nix side for a while and nobody noticed.)
