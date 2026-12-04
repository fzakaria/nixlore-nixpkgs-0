From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: use `bun install --offline`
Date: Fri, 04 Dec 2026 08:00:09 +0000
Message-ID: <589032.rc4797060347@nixpkgs.nixlore.dev>
In-Reply-To: <589032.patch.c3b6c92ddc04@nixpkgs.nixlore.dev>
References: <589032@nixpkgs.nixlore.dev> <589032.patch.c3b6c92ddc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589032#discussion_r4797060347
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -46,58 +40,26 @@ let
> [...]
> +        export BUN_INSTALL_CACHE_DIR=$(mktemp -d)/bun-cache
> +        bun pm fetch --os='*' --cpu='*' --libc='*'
> +        find "$BUN_INSTALL_CACHE_DIR" -mindepth 2 -maxdepth 3 -type l -delete
> +        find "$BUN_INSTALL_CACHE_DIR" -mindepth 1 -maxdepth 2 -type d -empty -delete
>  
>          mkdir -p $out
> -        find . -type d -name node_modules -exec cp -R --parents {} $out \;
> +        LC_ALL=C tar --sort=name --mtime="@$SOURCE_DATE_EPOCH" --owner=0 --group=0 --numeric-owner --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime --zstd -cf $out/bun-cache.tar.zst -C "$BUN_INSTALL_CACHE_DIR" .

Nit: can we make that multi-line pls?
