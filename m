From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm: fix build via `-enable-gmp-cflags=false`
Date: Fri, 29 Aug 2025 22:12:02 +0000
Message-ID: <437237.rc2311430796@nixpkgs.nixlore.dev>
In-Reply-To: <437237.rc2301977712@nixpkgs.nixlore.dev>
References: <437237@nixpkgs.nixlore.dev> <437237.rc2301977712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437237#discussion_r2311430796
X-GitHub-Login: panicgh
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

This seems not to work fully. As quick check I prepended _GNU_SOURCE to the main.c, but then there are more errors in other files.

```diff
--- a/pkgs/by-name/ec/ecm/package.nix
+++ b/pkgs/by-name/ec/ecm/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation {
     patchShebangs test.ecmfactor
     patchShebangs test.ecm
     substituteInPlace test.ecm --replace /bin/rm rm
+
+    sed -i '1i#define _GNU_SOURCE' main.c
   '';

   # See https://trac.sagemath.org/ticket/19233
```

```
$ nix build --print-out-paths --no-link -f . ecm -L
...
ecm> gcc -DHAVE_CONFIG_H -I.  -DOUTSIDE_LIBECM   -g -W -Wall -Wundef -pedantic -std=c99 -c -o ecm-resume.o `test -f 'resume.c' || echo './'`resume.c
ecm> resume.c: In function 'write_resumefile_line':
ecm> resume.c:511:7: error: implicit declaration of function 'gethostname' [-Wimplicit-function-declaration]
ecm>   511 |   if (gethostname (mname, 32) != 0)
ecm>       |       ^~~~~~~~~~~
ecm> resume.c: In function 'write_resumefile':
ecm> resume.c:576:8: error: implicit declaration of function 'fileno' [-Wimplicit-function-declaration]
ecm>   576 |   fd = fileno (file);
ecm>       |        ^~~~~~
ecm> make[2]: *** [Makefile:1565: ecm-resume.o] Error 1
```
