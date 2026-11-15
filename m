From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orangefs: 2.9.8 -> 2.10.1
Date: Sun, 15 Nov 2026 16:15:44 +0000
Message-ID: <588652.patch.81fe9d976d9a@nixpkgs.nixlore.dev>
In-Reply-To: <588652@nixpkgs.nixlore.dev>
References: <588652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588652/commits/81fe9d976d9a6a80b25a5f2035b10cb480f5fcae
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orangefs/package.nix | 40 +++++++++++-----------------
 1 file changed, 16 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/or/orangefs/package.nix b/pkgs/by-name/or/orangefs/package.nix
index b6118d73d3d2..5c027a59fd19 100644
--- a/pkgs/by-name/or/orangefs/package.nix
+++ b/pkgs/by-name/or/orangefs/package.nix
@@ -1,8 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch,
+  fetchFromGitHub,
   bison,
   flex,
   autoreconfHook,
@@ -10,28 +9,20 @@
   db,
   attr,
   perl,
-  tcsh,
   nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "orangefs";
-  version = "2.9.8";
+  version = "2.10.1";
 
-  src = fetchurl {
-    url = "http://download.orangefs.org/current/source/orangefs-${finalAttrs.version}.tar.gz";
-    hash = "sha256-WJ97bEyOqblrYUJ/kAWtC+JYy0NwK0fZ8wTIEoyiXjA=";
+  src = fetchFromGitHub {
+    owner = "waltligon";
+    repo = "orangefs";
+    tag = finalAttrs.version;
+    hash = "sha256-bWQFr/37dmGyz9wmzGhmBI44CgAhBLlbKGMXf25c7zY=";
   };
 
-  patches = [
-    # Pull upstream fix for -fno-common toolchains
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/waltligon/orangefs/commit/f472beb50356bea657d1c32f1ca8a73e4718fd57.patch";
-      hash = "sha256-UTUIVBFW+y5P42T7somLi9uDMoLI69Yik9W/3pwLWEk=";
-    })
-  ];
-
   nativeBuildInputs = [
     bison
     flex
@@ -42,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     db
     attr
-    tcsh
   ];
 
   postPatch = ''
@@ -54,11 +44,17 @@ stdenv.mkDerivation (finalAttrs: {
 
     # perl interpreter needs to be fixed or build fails
     patchShebangs ./src/apps/admin/pvfs2-genconfig
-
-    # symlink points to a location in /usr
-    rm ./src/client/webpack/ltmain.sh
   '';
 
+  # m4 macros are not in the default search path
+  autoreconfFlags = [
+    "--install"
+    "--force"
+    "--verbose"
+    "-I"
+    "maint/config"
+  ];
+
   configureFlags = [
     "--sysconfdir=/etc/orangefs"
     "--enable-shared"
@@ -74,10 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = ''
-    for f in pvfs2-getmattr pvfs2-setmattr; do
-      substituteInPlace $out/bin/$f --replace '#!/bin/csh' '#!${tcsh}/bin/tcsh'
-    done
-
     sed -i 's:openssl:${openssl}/bin/openssl:' $out/bin/pvfs2-gen-keys.sh
   '';
 
