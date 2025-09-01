From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: 0.16.3 -> 0.17.0
Date: Mon, 01 Sep 2025 02:11:28 +0000
Message-ID: <432651.rc2312760411@nixpkgs.nixlore.dev>
In-Reply-To: <432651.patch.6d48c1b7bc9e@nixpkgs.nixlore.dev>
References: <432651@nixpkgs.nixlore.dev> <432651.patch.6d48c1b7bc9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432651#discussion_r2312760411
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
> @@ -14,31 +16,56 @@
> [...]
> +      # bash
> +      ''
> +        mkdir $out
> +        find $cargoDeps -maxdepth 1 -exec sh -c "ln -s {} $out/\$(basename {})" \;
> +        rm $out/presage-store-sqlite-*
> +        cp -r $cargoDeps/presage-store-sqlite-* $out
> +        chmod +w $out/presage-store-sqlite-*
> +        ln -s ${presage}/.sqlx $out/presage-store-sqlite-*

Neither [Alpine](https://gitlab.alpinelinux.org/alpine/aports/-/blob/5385513d1932707b1aea539228af8c0b41bfec29/community/flare/APKBUILD) nor the [AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=flare&id=9dd772dd6a737b8b59cdc9224ae9987e2882163b) do something like this. Is it really needed?
