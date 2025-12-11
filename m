From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcipher: 4.6.1 -> 4.12.0
Date: Thu, 11 Dec 2025 14:36:45 +0000
Message-ID: <443808.rc2610838033@nixpkgs.nixlore.dev>
In-Reply-To: <443808.patch.99cdbb56c7f6@nixpkgs.nixlore.dev>
References: <443808@nixpkgs.nixlore.dev> <443808.patch.99cdbb56c7f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443808#discussion_r2610838033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlcipher/package.nix b/pkgs/by-name/sq/sqlcipher/package.nix
> @@ -42,29 +44,61 @@ stdenv.mkDerivation rec {
> [...]
> +    ln --symbolic --force "$f" $out/lib/libsqlcipher.0.dylib
> +    ln --symbolic --force "$f" $out/lib/libsqlcipher.dylib
> +    ln --symbolic --force "$f" $out/lib/libsqlite3.dylib
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    f=$(echo $out/lib/libsqlcipher.so.*)
> +    ln --symbolic --force "$f" $out/lib/libsqlcipher.so.0
> +    ln --symbolic --force "$f" $out/lib/libsqlcipher.so

```suggestion
    rm $out/lib/libsqlite3.0.dylib $out/lib/libsqlite3.dylib
    f=$(echo $out/lib/libsqlcipher.*.dylib)
    ln -sf "$f" $out/lib/libsqlcipher.0.dylib
    ln -sf "$f" $out/lib/libsqlcipher.dylib
    ln -sf "$f" $out/lib/libsqlite3.dylib
  ''
  + lib.optionalString stdenv.hostPlatform.isLinux ''
    rm -f $out/lib/libsqlite3.so $out/lib/libsqlite3.so.0
    f=$(echo $out/lib/libsqlcipher.so.*)
    ln -sf "$f" $out/lib/libsqlcipher.so.0
    ln -sf "$f" $out/lib/libsqlcipher.so
```
