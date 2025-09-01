From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: 0.16.3 -> 0.17.0
Date: Mon, 01 Sep 2025 03:00:44 +0000
Message-ID: <432651.rc2312796706@nixpkgs.nixlore.dev>
In-Reply-To: <432651.rc2312760411@nixpkgs.nixlore.dev>
References: <432651@nixpkgs.nixlore.dev> <432651.rc2312760411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432651#discussion_r2312796706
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

Actually, setting
```nix
env.SQLX_OFFLINE_DIR = "${presage}/.sqlx";
```
should be sufficient: https://github.com/launchbadge/sqlx/blob/69bb5952ab665f6edfb461b45e63cc3b6d99a4d0/sqlx-macros-core/src/query/mod.rs#L176
But we need to wait for https://github.com/launchbadge/sqlx/pull/3962 to hit our version of sqlx.
