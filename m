From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: 0.16.3 -> 0.17.0
Date: Mon, 01 Sep 2025 06:04:09 +0000
Message-ID: <432651.rc2312967088@nixpkgs.nixlore.dev>
In-Reply-To: <432651.rc2312760411@nixpkgs.nixlore.dev>
References: <432651@nixpkgs.nixlore.dev> <432651.rc2312760411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432651#discussion_r2312967088
X-GitHub-Login: MarcelCoding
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

I've actually just copied it from the maintainers flatpack package.
