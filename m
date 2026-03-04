From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libzip: LZMA support disabled by default breaks Ark extracting LZMA-compressed zip archives
Date: Wed, 04 Mar 2026 06:36:49 +0000
Message-ID: <496396.c3995616523@nixpkgs.nixlore.dev>
In-Reply-To: <496396@nixpkgs.nixlore.dev>
References: <496396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496396#issuecomment-3995616523
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree we should just flip all them on. https://en.wikipedia.org/wiki/ZIP_(file_format)#Compression_methods says all the compression formats are part of standardized `ZIP` spec. Let's compare closure size for this patch:
```diff
--- a/pkgs/by-name/li/libzip/package.nix
+++ b/pkgs/by-name/li/libzip/package.nix
@@ -9 +9 @@
-  withBzip2 ? false,
+  withBzip2 ? true,
@@ -11 +11 @@
-  withLZMA ? false,
+  withLZMA ? true,
@@ -15 +15 @@
-  withZstd ? false,
+  withZstd ? true,
```
Before:
```
nix path-info -rsSh $(nix-build -A libzip) | unnix
/<<NIX>>/libunistring-1.4.1        2.0 MiB         2.0 MiB
/<<NIX>>/xgcc-15.2.0-libgcc      193.0 KiB       193.0 KiB
/<<NIX>>/libidn2-2.3.8           368.3 KiB         2.3 MiB
/<<NIX>>/glibc-2.42-51            29.0 MiB        31.5 MiB
/<<NIX>>/zlib-1.3.1              129.2 KiB        31.6 MiB
/<<NIX>>/libzip-1.11.4           250.8 KiB        31.9 MiB
```
After:
```
nix path-info -rsSh $(nix-build -A libzip) | unnix
/<<NIX>>/libunistring-1.4.1        2.0 MiB         2.0 MiB
/<<NIX>>/xgcc-15.2.0-libgcc      193.0 KiB       193.0 KiB
/<<NIX>>/libidn2-2.3.8           368.3 KiB         2.3 MiB
/<<NIX>>/glibc-2.42-51            29.0 MiB        31.5 MiB
/<<NIX>>/xz-5.8.2                837.8 KiB        32.3 MiB
/<<NIX>>/gcc-15.2.0-libgcc       193.1 KiB       193.1 KiB
/<<NIX>>/gcc-15.2.0-lib            9.8 MiB        41.5 MiB
/<<NIX>>/zstd-1.5.7                1.1 MiB        42.7 MiB
/<<NIX>>/zlib-1.3.1              129.2 KiB        31.6 MiB
/<<NIX>>/bzip2-1.0.8              86.9 KiB        31.6 MiB
/<<NIX>>/libzip-1.11.4           265.6 KiB        44.0 MiB
```
It's 13MB. Of which 9.8 (most) comes from from `/<<NIX>>/gcc-15.2.0-lib`, which is a c++ runtime dependency of `zstd`. `bzip2` and `xz` are already present in `stdenv`. And in a default `nixos` install all 3 are already present via `nixos/modules/config/system-path.nix`.

Even if we ignore `zstd` which pulls in `/<<NIX>>/gcc-15.2.0-lib`: `/<<NIX>>/gcc-15.2.0-lib` alone is probably present via other c++ dependencies. In `stdenv` it's `gcc` itself.
