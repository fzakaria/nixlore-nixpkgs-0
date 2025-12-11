From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcipher: 4.6.1 -> 4.12.0
Date: Thu, 11 Dec 2025 14:35:59 +0000
Message-ID: <443808.rc2610835258@nixpkgs.nixlore.dev>
In-Reply-To: <443808.patch.99cdbb56c7f6@nixpkgs.nixlore.dev>
References: <443808@nixpkgs.nixlore.dev> <443808.patch.99cdbb56c7f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443808#discussion_r2610835258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlcipher/package.nix b/pkgs/by-name/sq/sqlcipher/package.nix
> @@ -42,29 +44,61 @@ stdenv.mkDerivation rec {
> [...]
>    postInstall = ''
> -    installManPage sqlcipher.1
> +    mv $out/bin/{sqlite3,sqlcipher}
> +    mkdir $out/include/sqlcipher
> +    mv $out/include/sqlite3.h $out/include/sqlcipher/sqlite3.h
> +    mv $out/include/sqlite3ext.h $out/include/sqlcipher/sqlite3ext.h
> +    mv $out/lib/lib{sqlite3,sqlcipher}.a
> +    rm -f $out/lib/libsqlite3.0.dylib $out/lib/libsqlite3.dylib $out/lib/libsqlite3.so $out/lib/libsqlite3.so.0

```suggestion
```
