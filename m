From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: build with fts_flatcurve
Date: Thu, 30 Apr 2026 10:34:45 +0000
Message-ID: <510917.c4351720344@nixpkgs.nixlore.dev>
In-Reply-To: <510917@nixpkgs.nixlore.dev>
References: <510917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510917#issuecomment-4351720344
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c3fc184b3f6d5c61554e28d75da2a6b865678413 (master)

```patch
diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index 69d843c21e57..54be7f4a0a2c 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     libstemmer
     cyrus_sasl.dev
   ]
-  ++ lib.optionals (lib.versionAtLeast version "2.4") [
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && lib.versionAtLeast version "2.4") [
     # fts_flatcurve built-in
     xapian
   ]
```

```
  CC       ssl-settings.lo
  CCLD     libssl_iostream_openssl.la
  CCLD     libssl_iostream.la
  CCLD     test-iostream-ssl

*** Warning: Linking the executable test-iostream-ssl against the loadable module
*** libssl_iostream_openssl.so is not portable!
ld: can't link with bundle (MH_BUNDLE) only dylibs (MH_DYLIB) file './.libs/libssl_iostream_openssl.so' for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:874: test-iostream-ssl] Error 1
make[3]: Leaving directory '/nix/var/nix/builds/nix-59466-1329312405/source/src/lib-ssl-iostream'
make[2]: *** [Makefile:612: all-recursive] Error 1
make[2]: Leaving directory '/nix/var/nix/builds/nix-59466-1329312405/source/src'
make[1]: *** [Makefile:742: all-recursive] Error 1
make[1]: Leaving directory '/nix/var/nix/builds/nix-59466-1329312405/source'
make: *** [Makefile:584: all] Error 2
```
