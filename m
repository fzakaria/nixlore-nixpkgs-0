From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4_7: init at 4.7-stable
Date: Fri, 19 Jun 2026 13:43:07 +0000
Message-ID: <533148.rc3442845221@nixpkgs.nixlore.dev>
In-Reply-To: <533148.patch.4d2c1e88b4ba@nixpkgs.nixlore.dev>
References: <533148@nixpkgs.nixlore.dev> <533148.patch.4d2c1e88b4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533148#discussion_r3442845221
X-GitHub-Login: corngood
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

Is this an upstream bug?
