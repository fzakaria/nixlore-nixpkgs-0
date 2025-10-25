From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Sat, 25 Oct 2025 05:48:27 +0000
Message-ID: <452315.rc2462588839@nixpkgs.nixlore.dev>
In-Reply-To: <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2462588839
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace/package.nix b/pkgs/by-name/mo/monaspace/package.nix
> @@ -58,4 +33,35 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +        inherit (font) hash;
> +      };
> +
> +      installPhase = ''
> +        runHook preInstall
> +
> +        # The result of unzipping the file is a folder containing a folder containing the font file/-s
> +        install -Dm644 **/**/*.* -t $out/share/fonts/${font.destination}

The comment I made about removing `stripRoot = false` affects this.

Also, instead of installing everything at a certain level of the hierarchy, assuming that everything in the extracted archive are fonts, only install those files with the correct file extension.

```suggestion
        mkdir -p "$out/share/fonts/${destination}"
        find . -type f \( -name "*.otf" -o -name "*.ttf" -o -name "*.woff" \) \
          -exec install -Dm644 {} $out/share/fonts/${destination} \;
```
