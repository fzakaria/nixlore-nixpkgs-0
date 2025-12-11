From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcipher: 4.6.1 -> 4.12.0
Date: Thu, 11 Dec 2025 17:05:47 +0000
Message-ID: <443808.rc2611381866@nixpkgs.nixlore.dev>
In-Reply-To: <443808.rc2610838033@nixpkgs.nixlore.dev>
References: <443808@nixpkgs.nixlore.dev> <443808.rc2610838033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443808#discussion_r2611381866
X-GitHub-Login: kyehn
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

No, it needs to be deleted before rename
