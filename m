From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop: use electron-builder, update to electron_39, update license
Date: Sat, 10 Jan 2026 16:36:42 +0000
Message-ID: <474644.rc2678805117@nixpkgs.nixlore.dev>
In-Reply-To: <474644.patch.4b9156c64ee5@nixpkgs.nixlore.dev>
References: <474644@nixpkgs.nixlore.dev> <474644.patch.4b9156c64ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474644#discussion_r2678805117
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -63,62 +67,76 @@ stdenv.mkDerivation (
> [...]
>  
>        # executable wrapper
>        # LD_PRELOAD workaround for sqlcipher not found: https://github.com/matrix-org/seshat/issues/102
> -      makeWrapper '${electron}/bin/electron' "$out/bin/${executableName}" \
> +      makeWrapper '${lib.getExe electron}' "$out/bin/${executableName}" \
>          --set LD_PRELOAD ${sqlcipher}/lib/libsqlcipher.so \
> -        --add-flags "$out/share/element/electron" \
> +        --set-default ELECTRON_IS_DEV 0 \

Have you checked what implications this has?
