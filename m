From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: 0.16.3 -> 0.17.0
Date: Mon, 01 Sep 2025 02:46:24 +0000
Message-ID: <432651.rc2312785618@nixpkgs.nixlore.dev>
In-Reply-To: <432651.rc2312760411@nixpkgs.nixlore.dev>
References: <432651@nixpkgs.nixlore.dev> <432651.rc2312760411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432651#discussion_r2312785618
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

I see. Otherwise compiling `presage-store-sqlite` fails with
```
error: set `DATABASE_URL` to use query macros online, or run `cargo sqlx prepare` to update the query cache
```
Maybe this is nicer to do in `fetchCargoVendor`'s `postBuild`?
