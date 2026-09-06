From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overpass: use installFonts hook
Date: Sun, 06 Sep 2026 20:21:04 +0000
Message-ID: <560632.rc3945161694@nixpkgs.nixlore.dev>
In-Reply-To: <560632.rc3945079692@nixpkgs.nixlore.dev>
References: <560632@nixpkgs.nixlore.dev> <560632.rc3945079692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560632#discussion_r3945161694
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overpass/package.nix b/pkgs/by-name/ov/overpass/package.nix
> @@ -13,14 +14,15 @@ stdenvNoCC.mkDerivation rec {
> [...]
> -    install -Dm644 */*/*.otf -t $out/share/fonts/opentype
> -    install -Dm644 */*/*.ttf -t $out/share/fonts/truetype
> -    install -Dm644 *.md  -t $out/share/doc/${pname}-${version}
> +  nativeBuildInputs = [ installFonts ];
>  
> -    runHook postInstall
> +  postInstall = ''
> +    install -Dm644 *.md  -t $out/share/doc/${pname}-${version}

Sure, no problem.

It is not that we must remove unnecessary variables, it is just that we should not reuse `pname` attribute. It is not meant to be reused anywhere. Better using a string literal here.

Let's say that for some reason you override `overpass` and the `pname` attribute... then the installation path will change as well... and it should not.

Hope it helps, let me know.
