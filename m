From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] hdf4: always enable szip support
Date: Sat, 07 Nov 2026 00:43:53 +0000
Message-ID: <584219.patch.c844e4bb091e@nixpkgs.nixlore.dev>
In-Reply-To: <584219@nixpkgs.nixlore.dev>
References: <584219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584219/commits/c844e4bb091e40845204a85add86c25932aca4e3
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

szip has an unfree license, but its dropin replacement
libaec has BSD license.
---
 pkgs/by-name/hd/hdf4/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hd/hdf4/package.nix b/pkgs/by-name/hd/hdf4/package.nix
index 045a5b5092db..b22b3ea7f240 100644
--- a/pkgs/by-name/hd/hdf4/package.nix
+++ b/pkgs/by-name/hd/hdf4/package.nix
@@ -8,8 +8,7 @@
   uselibtirpc ? stdenv.hostPlatform.isLinux,
   libtirpc,
   zlib,
-  szipSupport ? false,
-  szip,
+  libaec,
   javaSupport ? false,
   jdk,
   fortranSupport ? false,
@@ -36,10 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libjpeg
+    libaec
     zlib
   ]
   ++ lib.optional javaSupport jdk
-  ++ lib.optional szipSupport szip
   ++ lib.optional uselibtirpc libtirpc;
 
   cmakeFlags = [
@@ -51,8 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "HDF4_ENABLE_Z_LIB_SUPPORT" true)
     (lib.cmakeBool "HDF4_ENABLE_NETCDF" netcdfSupport)
     (lib.cmakeBool "HDF4_BUILD_FORTRAN" fortranSupport)
-    (lib.cmakeBool "HDF4_ENABLE_SZIP_SUPPORT" szipSupport)
-    (lib.cmakeBool "HDF4_ENABLE_SZIP_ENCODING" szipSupport)
+    (lib.cmakeBool "HDF4_ENABLE_SZIP_SUPPORT" true)
+    (lib.cmakeBool "HDF4_ENABLE_SZIP_ENCODING" true)
     (lib.cmakeBool "HDF4_BUILD_JAVA" javaSupport)
     (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
   ]
@@ -87,8 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
     inherit
       uselibtirpc
       libtirpc
-      szipSupport
-      szip
       javaSupport
       jdk
       ;
