From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm: fix build via `-enable-gmp-cflags=false`
Date: Tue, 26 Aug 2025 19:44:25 +0000
Message-ID: <437237.rc2301977712@nixpkgs.nixlore.dev>
In-Reply-To: <437237.patch.6ea6f7bcb271@nixpkgs.nixlore.dev>
References: <437237@nixpkgs.nixlore.dev> <437237.patch.6ea6f7bcb271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437237#discussion_r2301977712
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecm/package.nix b/pkgs/by-name/ec/ecm/package.nix
> @@ -26,8 +26,13 @@ stdenv.mkDerivation {
>      substituteInPlace test.ecm --replace /bin/rm rm
>    '';
>  
> -  # See https://trac.sagemath.org/ticket/19233
> -  configureFlags = lib.optional stdenv.hostPlatform.isDarwin "--disable-asm-redc";
> +  configureFlags = [
> +    # Otherwise, gethostname is not available with c99 (the default) and gcc-15.
> +    "CFLAGS=-std=gnu99"

I guess this should be fixed upstream ideally; maybe by adding
```c
#define _GNU_SOURCE
```
in the appropriate places :thinking:
