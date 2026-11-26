From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libogg: add pkgConfigModules/cmakeConfigModules and tests
Date: Thu, 26 Nov 2026 21:49:49 +0000
Message-ID: <593871.patch.ebfd599374de@nixpkgs.nixlore.dev>
In-Reply-To: <593871@nixpkgs.nixlore.dev>
References: <593871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593871/commits/ebfd599374de4268eee611c462c03d72a2343f03
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libogg/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libogg/package.nix b/pkgs/by-name/li/libogg/package.nix
index 2a1a122190bd..8eadbf85cb30 100644
--- a/pkgs/by-name/li/libogg/package.nix
+++ b/pkgs/by-name/li/libogg/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   cmake,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,6 +35,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     description = "Media container library to manipulate Ogg files";
     longDescription = ''
@@ -44,5 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://xiph.org/ogg/";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "ogg" ];
+    cmakeConfigModules = [ "Ogg" ];
   };
 })
