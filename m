From: "zabenn" <zabenn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4_7: init at 4.7-stable
Date: Mon, 22 Jun 2026 17:35:17 +0000
Message-ID: <533148.rc3454233969@nixpkgs.nixlore.dev>
In-Reply-To: <533148.rc3442845221@nixpkgs.nixlore.dev>
References: <533148@nixpkgs.nixlore.dev> <533148.rc3442845221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533148#discussion_r3454233969
X-GitHub-Login: zabenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -400,10 +408,15 @@ let
> [...]
> -        preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
> -          export HOME=$(mktemp -d)
> -        '';
> +        # Godot 4.7+ with system HarfBuzz needs explicit raster linkage,
> +        # and darwin needs $HOME/.cache/clang/ModuleCache.
> +        preBuild =
> +          lib.optionalString (!withBuiltins && lib.versionAtLeast version "4.7") ''
> +            export NIX_LDFLAGS="$NIX_LDFLAGS -lharfbuzz-raster"

Yeah, Godot uses HarfBuzz's raster component without explicitly linking it right now
