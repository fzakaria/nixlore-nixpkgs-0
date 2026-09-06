From: "caveman210" <caveman210@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overpass: use installFonts hook
Date: Sun, 06 Sep 2026 20:36:13 +0000
Message-ID: <560632.rc3945197313@nixpkgs.nixlore.dev>
In-Reply-To: <560632.rc3945079692@nixpkgs.nixlore.dev>
References: <560632@nixpkgs.nixlore.dev> <560632.rc3945079692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560632#discussion_r3945197313
X-GitHub-Login: caveman210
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

I think I've got it, yeah. Thank you for the response!
