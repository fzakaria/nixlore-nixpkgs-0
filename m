From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: use available bootstrap binaries on aarch64-musl
Date: Sun, 12 Oct 2025 20:15:53 +0000
Message-ID: <451420.rc2424878546@nixpkgs.nixlore.dev>
In-Reply-To: <451420.rc2424769373@nixpkgs.nixlore.dev>
References: <451420@nixpkgs.nixlore.dev> <451420.rc2424769373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451420#discussion_r2424878546
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -123,7 +123,9 @@ in
>        ghc98 = compiler.ghc984;
>        ghc9101 = callPackage ../development/compilers/ghc/9.10.1.nix {
>          bootPkgs =
> -          if stdenv.buildPlatform.isDarwin then
> +          if stdenv.buildPlatform.isAarch64 && stdenv.buildPlatform.isMusl then
> +            bb.packages.ghc984Binary
> +          else if stdenv.buildPlatform.isDarwin then

Fair. I built pkgsMusl.pandoc for testing, which seems to use 9.10.3.
I would argue that this would be handled correctly by marking 9.10.1 as broken when bootPkgs.ghc is 9.8.4.

I was not aware of #444249. It indeed seems nicer, however my lack of Haskell experience makes it difficult to judge how likely it is to get merged soon. I would like to restore the pkgsMusl.ghc build again, which was originally made possible in #395724.
