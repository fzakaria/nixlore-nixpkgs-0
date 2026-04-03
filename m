From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: use installFonts hook
Date: Fri, 03 Apr 2026 22:51:09 +0000
Message-ID: <500040.rc3034661606@nixpkgs.nixlore.dev>
In-Reply-To: <500040.rc3008260082@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev> <500040.rc3008260082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040#discussion_r3034661606
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -85,16 +87,6 @@ stdenvNoCC.mkDerivation rec {
> [...]
>    '';
>  
> -  installPhase = ''
> -    runHook preInstall
> -
> -    mkdir -p $out/share/fonts/truetype $out/share/fonts/woff2
> -    cp build/fonts/*/*.ttf $out/share/fonts/truetype/
> -    cp build/fonts/*/*.woff2 $out/share/fonts/woff2/

I'm afraid I don't quite understand what you're asking for advice on here? the one thing is that the output should be `webfont` (no "s'). Creating the outputs is part of the migration, there's no reason to make it its own step.
