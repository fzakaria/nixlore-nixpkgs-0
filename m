From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: drop
Date: Sun, 07 Sep 2025 00:35:43 +0000
Message-ID: <440400.rc2328418557@nixpkgs.nixlore.dev>
In-Reply-To: <440400.rc2327745650@nixpkgs.nixlore.dev>
References: <440400@nixpkgs.nixlore.dev> <440400.rc2327745650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440400#discussion_r2328418557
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

Hm, why is that? I assume the LLVM patches could be extended back, and `subopt` should work for the bootstrap. But maybe I’m missing something (significant changes in the backend around that time?).

OTOH I don’t think it’s worthwhile, compared to doing the cross bindist thing.
