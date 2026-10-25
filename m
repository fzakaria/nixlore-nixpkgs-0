From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssl: drop archaic conditionals
Date: Sun, 25 Oct 2026 18:46:39 +0000
Message-ID: <578935.patch.a7444f2d4a84@nixpkgs.nixlore.dev>
In-Reply-To: <578935@nixpkgs.nixlore.dev>
References: <578935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578935/commits/a7444f2d4a840e08952edd0c6e4d7af17733e3c3
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we only cary openssl 3.5 and 4.1, so all of these conditionals based on
1.1.1, 3.0, and 3.3 are no longer necessary.
---
 .../development/libraries/openssl/default.nix | 25 ++++++-------------
 1 file changed, 8 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 6fa3912ed099..9730c9f9b8cc 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -63,18 +63,11 @@ let
       postPatch = ''
         patchShebangs Configure
       ''
-      + lib.optionalString (lib.versionOlder version "1.1.1") ''
-        patchShebangs test/*
-        for a in test/t* ; do
-          substituteInPlace "$a" \
-            --replace /bin/rm rm
-        done
-      ''
       # config is a configure script which is not installed.
-      + lib.optionalString (lib.versionAtLeast version "1.1.1") ''
+      + ''
         substituteInPlace config --replace '/usr/bin/env' '${buildPackages.coreutils}/bin/env'
       ''
-      + lib.optionalString (lib.versionAtLeast version "1.1.1" && stdenv.hostPlatform.isMusl) ''
+      + lib.optionalString stdenv.hostPlatform.isMusl ''
         substituteInPlace crypto/async/arch/async_posix.h \
           --replace '!defined(__ANDROID__) && !defined(__OpenBSD__)' \
                     '!defined(__ANDROID__) && !defined(__OpenBSD__) && 0'
@@ -145,9 +138,7 @@ let
           x86_64-solaris = "./Configure solaris64-x86_64-gcc";
           powerpc-linux = "./Configure linux-ppc";
           powerpc64-linux = "./Configure linux-ppc64";
-          riscv32-linux = "./Configure ${
-            if lib.versionAtLeast version "3.2" then "linux32-riscv32" else "linux-latomic"
-          }";
+          riscv32-linux = "./Configure linux32-riscv32";
           riscv64-linux = "./Configure linux64-riscv64";
         }
         .${stdenv.hostPlatform.system} or (
@@ -218,13 +209,13 @@ let
       ++ lib.optional enableSSL3 "enable-ssl3"
       # We select KTLS here instead of the configure-time detection (which we patch out).
       # KTLS should work on FreeBSD 13+ as well, so we could enable it if someone tests it.
-      ++ lib.optional (lib.versionAtLeast version "3.0.0" && enableKTLS) "enable-ktls"
-      ++ lib.optional (lib.versionAtLeast version "1.1.1" && stdenv.hostPlatform.isAarch64) "no-afalgeng"
+      ++ lib.optional enableKTLS "enable-ktls"
+      ++ lib.optional stdenv.hostPlatform.isAarch64 "no-afalgeng"
       # OpenSSL needs a specific `no-shared` configure flag.
       # See https://wiki.openssl.org/index.php/Compilation_and_Installation#Configure_Options
       # for a comprehensive list of configuration options.
-      ++ lib.optional (lib.versionAtLeast version "1.1.1" && static) "no-shared"
-      ++ lib.optional (lib.versionAtLeast version "3.0.0" && static) "no-module"
+      ++ lib.optional static "no-shared"
+      ++ lib.optional static "no-module"
       # This introduces a reference to the CTLOG_FILE which is undesired when
       # trying to build binaries statically.
       ++ lib.optional static "no-ct"
@@ -371,7 +362,7 @@ let
             exit 1
           fi
         ''
-        + lib.optionalString (lib.versionAtLeast version "3.3.0") ''
+        + ''
           # cleanup cmake helpers for now (for OpenSSL >= 3.3), only rely on pkg-config.
           # pkg-config gets its paths fixed correctly
           rm -rf $dev/lib/cmake
