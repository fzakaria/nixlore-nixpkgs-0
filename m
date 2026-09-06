From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overpass: use installFonts hook
Date: Sun, 06 Sep 2026 19:51:07 +0000
Message-ID: <560632.rc3945079692@nixpkgs.nixlore.dev>
In-Reply-To: <560632.patch.393df32fa7f8@nixpkgs.nixlore.dev>
References: <560632@nixpkgs.nixlore.dev> <560632.patch.393df32fa7f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560632#discussion_r3945079692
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

```suggestion
    install -Dm644 *.md  -t $out/share/doc/overpass-${version}
```

Reusing `pname` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
