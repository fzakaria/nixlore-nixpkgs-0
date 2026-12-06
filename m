From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: use ld.bfd instead of gold
Date: Sun, 06 Dec 2026 11:04:01 +0000
Message-ID: <595942.rc4816443354@nixpkgs.nixlore.dev>
In-Reply-To: <595942.rc4816409694@nixpkgs.nixlore.dev>
References: <595942@nixpkgs.nixlore.dev> <595942.rc4816409694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595942#discussion_r4816443354
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.0.2-binary.nix b/pkgs/development/compilers/ghc/9.0.2-binary.nix
> @@ -326,9 +326,6 @@ stdenv.mkDerivation {
>              --interpreter ${stdenv.cc.bintools.dynamicLinker} {} \;
>        '';
>  
> -  # fix for `configure: error: Your linker is affected by binutils #16177`
> -  preConfigure = lib.optionalString stdenv.targetPlatform.isAarch32 "LD=ld.gold";

There were actually never any aarch32 bindists for 9.0.2 or for 9.8.4, so this doesn't break anything.
