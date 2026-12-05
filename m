From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpython: pin python<3.15 to openssl 3.5
Date: Sat, 05 Dec 2026 21:19:49 +0000
Message-ID: <598108.patch.f3516af87f73@nixpkgs.nixlore.dev>
In-Reply-To: <598108@nixpkgs.nixlore.dev>
References: <598108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598108/commits/f3516af87f73c509491ea53d49b2b46b689d81aa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is currently no support and this unblocks the update of the openssl
attribute.
---
 pkgs/development/interpreters/python/cpython/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 5ed4be532cd6..2be478f5141f 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -27,6 +27,7 @@
   ncurses,
   withOpenssl ? !withMinimalDeps,
   openssl,
+  openssl_3_5,
   withSqlite ? !withMinimalDeps,
   sqlite,
   xz,
@@ -281,7 +282,7 @@ let
       libxcrypt
     ]
     ++ optionals withOpenssl [
-      openssl
+      (if passthru.pythonAtLeast "3.15" then openssl else openssl_3_5)
     ]
     ++ optionals withSqlite [
       sqlite
@@ -501,7 +502,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-system-libmpdec"
   ]
   ++ optionals withOpenssl [
-    "--with-openssl=${openssl.dev}"
+    "--with-openssl=${if passthru.pythonAtLeast "3.15" then openssl.dev else openssl_3_5.dev}"
   ]
   ++ optionals tzdataSupport [
     "--with-tzpath=${tzdata}/share/zoneinfo"
@@ -798,7 +799,7 @@ stdenv.mkDerivation (finalAttrs: {
   # explicitly specify in our configure flags above.
   disallowedReferences =
     lib.optionals (withOpenssl && !static && !enableFramework) [
-      openssl.dev
+      (if passthru.pythonAtLeast "3.15" then openssl.dev else openssl_3_5.dev)
     ]
     ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
       # Ensure we don't have references to build-time packages.
