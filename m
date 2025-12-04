From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mindustry: 152.2 -> 153, fix `buildPhase`
Date: Thu, 04 Dec 2025 15:24:50 +0000
Message-ID: <467556.rc2589521688@nixpkgs.nixlore.dev>
In-Reply-To: <467556.patch.76df57e4a6bb@nixpkgs.nixlore.dev>
References: <467556@nixpkgs.nixlore.dev> <467556.patch.76df57e4a6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467556#discussion_r2589521688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
> @@ -155,16 +155,24 @@ stdenv.mkDerivation {
> [...]
> +      patchelf "$so" \
> +        --add-needed "$glewlib" \
> +        --add-needed "$sdllib"
> +    done
>      # Put the freshly-built libraries where the pre-built libraries used to be:
> -    cp arc-core/libs/*/* natives/natives-desktop/libs/
> -    cp extensions/freetype/libs/*/* natives/natives-freetype-desktop/libs/
> +    # (with v153: source paths changed, file dialogs & freetype added)

```suggestion
```
