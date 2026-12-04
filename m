From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: use `bun install --offline`
Date: Fri, 04 Dec 2026 08:00:25 +0000
Message-ID: <589032.rc4797062631@nixpkgs.nixlore.dev>
In-Reply-To: <589032.patch.c3b6c92ddc04@nixpkgs.nixlore.dev>
References: <589032@nixpkgs.nixlore.dev> <589032.patch.c3b6c92ddc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589032#discussion_r4797062631
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -153,7 +119,17 @@ stdenv.mkDerivation (finalAttrs: {
>    configurePhase = ''
>      runHook preConfigure
>  
> -    cp -R "$node_modules"/. .
> +    export BUN_INSTALL_CACHE_DIR="$(mktemp --directory)"
> +    tar --zstd --no-same-owner -xf "$bunDeps/bun-cache.tar.zst" -C "$BUN_INSTALL_CACHE_DIR"

same
