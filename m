From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.microhs: 0.15.4.0 -> 0.16.8.0
Date: Thu, 03 Dec 2026 04:44:02 +0000
Message-ID: <570645.rc4780015189@nixpkgs.nixlore.dev>
In-Reply-To: <570645.rc4660484129@nixpkgs.nixlore.dev>
References: <570645@nixpkgs.nixlore.dev> <570645.rc4660484129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570645#discussion_r4780015189
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/stage1.nix b/pkgs/development/compilers/microhs/stage1.nix
> @@ -13,23 +12,18 @@ stdenv.mkDerivation (
> [...]
>  
>      buildPhase = ''
>        runHook preBuild
>        mkdir -p bin
> +      make $makeFlags mhs.conf
>        printf 'Building bin/mhs using ${microhs-boot}/bin/mhs\n'
> -      ${microhs-boot}/bin/mhs -l -imhs -isrc -ipaths MicroHs.Main -o bin/mhs
> +      MHSDIR=. ${microhs-boot}/bin/mhs -l -imhs -isrc -ipaths MicroHs.Main -o bin/mhs

Changed, thanks.
