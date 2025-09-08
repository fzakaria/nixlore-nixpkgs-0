From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apophenia: init at 1.0
Date: Mon, 08 Sep 2025 22:18:17 +0000
Message-ID: <440621.rc2331495208@nixpkgs.nixlore.dev>
In-Reply-To: <440621.patch.44118d7a9ea1@nixpkgs.nixlore.dev>
References: <440621@nixpkgs.nixlore.dev> <440621.patch.44118d7a9ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440621#discussion_r2331495208
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apophenia/package.nix b/pkgs/by-name/ap/apophenia/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    # Ensure callers get our include dir
> +    if grep -q '^Cflags:[[:space:]]*$' "$out/lib/pkgconfig/apophenia.pc"; then
> +      sed -i "s|^Cflags:.*$|Cflags: -I$out/include|" "$out/lib/pkgconfig/apophenia.pc"
> +    fi
> +
> +    # Vendor dep .pc files so Requires: resolves without extra env
> +    ln -sf ${gsl.dev}/lib/pkgconfig/gsl.pc        "$out/lib/pkgconfig/gsl.pc"
> +    ln -sf ${sqlite.dev}/lib/pkgconfig/sqlite3.pc "$out/lib/pkgconfig/sqlite3.pc"

```suggestion
    ln -sf ${lib.getDev gsl}/lib/pkgconfig/gsl.pc        "$out/lib/pkgconfig/gsl.pc"
    ln -sf ${lib.getDev sqlite}/lib/pkgconfig/sqlite3.pc "$out/lib/pkgconfig/sqlite3.pc"
```
