From: "Sandesh282" <Sandesh282@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rhodium-libre, vt323, ostrich-sans, zilla-slab, drafting-mono: use installFonts hook
Date: Sat, 30 May 2026 11:07:20 +0000
Message-ID: <525524.rc3328596406@nixpkgs.nixlore.dev>
In-Reply-To: <525524.rc3327215691@nixpkgs.nixlore.dev>
References: <525524@nixpkgs.nixlore.dev> <525524.rc3327215691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525524#discussion_r3328596406
X-GitHub-Login: Sandesh282
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vt323/package.nix b/pkgs/by-name/vt/vt323/package.nix
> @@ -15,9 +16,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  installPhase = ''
> -    mkdir -p $out/share/fonts/truetype
> -    cp fonts/ttf/VT323-Regular.ttf $out/share/fonts/truetype
> +  nativeBuildInputs = [ installFonts ];
> +
> +  preInstall = ''
> +    rm -rf old

Done.
