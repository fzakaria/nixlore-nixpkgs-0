From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: test installed binaries
Date: Sun, 02 Aug 2026 00:12:20 +0000
Message-ID: <547963.rc3696984982@nixpkgs.nixlore.dev>
In-Reply-To: <547963.patch.ee56b1a3dd16@nixpkgs.nixlore.dev>
References: <547963@nixpkgs.nixlore.dev> <547963.patch.ee56b1a3dd16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547963#discussion_r3696984982
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
> @@ -128,9 +128,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  doCheck =
> -    !stdenv.hostPlatform.isMusl # iconv binary
> -  ;
> +  # XProtect may reject uninstalled libtool binaries on Darwin, so we run tests
> +  # from $out. Linux doesn't *have* to do it, but it makes sense to test
> +  # installed binaries anyway.
> +  doInstallCheck = !stdenv.hostPlatform.isMusl; # no iconv binary

Not sure how accurate the "no iconv binary" comment is. There seem to be no `/bin/iconv` in either `libiconv` or `pkgsStatic.libiconv` on x86_64-linux. But it *is* present for both in `iconv^bin`.
