From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsshub: 0-unstable-2025-11-28 -> 0-unstable-2026-03-03
Date: Sat, 28 Feb 2026 16:35:30 +0000
Message-ID: <494785.rc2867626833@nixpkgs.nixlore.dev>
In-Reply-To: <494785.rc2867620795@nixpkgs.nixlore.dev>
References: <494785@nixpkgs.nixlore.dev> <494785.rc2867620795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494785#discussion_r2867626833
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
> @@ -57,13 +75,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        --set "NODE_ENV" "production" \
>        --set "NO_LOGFILES" "true" \
> -      --set "TSX_TSCONFIG_PATH" "$out/lib/rsshub/tsconfig.json" \
> -      --append-flags "$out/lib/rsshub/dist/index.mjs"
> +      --add-flags "$out/lib/rsshub/dist/index.mjs"
>    '';
>  
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=master" ]; };

I verified with `nix-update`, it supports update the version automatically with `nix-update-script`, while `unstableGitUpdater` requires naming version manually
