From: "Anton Tetov Johansson" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libdjinterop: enable tests and validation for pkg-config and cmake-config
Date: Mon, 29 Jun 2026 14:49:42 +0000
Message-ID: <536693.patch.d308b9017aca@nixpkgs.nixlore.dev>
In-Reply-To: <536693@nixpkgs.nixlore.dev>
References: <536693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536693/commits/d308b9017aca443ace9f4e04ac8e0e2be6c31420
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdjinterop/package.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdjinterop/package.nix b/pkgs/by-name/li/libdjinterop/package.nix
index 6821840baa19..e2d5d40a7850 100644
--- a/pkgs/by-name/li/libdjinterop/package.nix
+++ b/pkgs/by-name/li/libdjinterop/package.nix
@@ -3,11 +3,12 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch2,
+  testers,
+  validatePkgConfig,
   boost,
   cmake,
   howard-hinnant-date,
   ninja,
-  pkg-config,
   sqlite,
   zlib,
 }:
@@ -42,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    pkg-config
+    validatePkgConfig
   ];
 
   outputs = [
@@ -57,15 +58,34 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  propagatedBuildInputs = [
+    howard-hinnant-date
+    sqlite
+    zlib
+  ];
+
+  strictDeps = true;
+
   cmakeFlags = [
     (lib.cmakeBool "SYSTEM_DATE_H" true)
   ];
 
+  doCheck = true;
+
+  passthru.tests = {
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+      moduleNames = [ "DjInterop" ];
+    };
+    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+  };
+
   meta = {
     homepage = "https://github.com/xsco/libdjinterop";
     description = "C++ library for access to DJ record libraries";
     license = lib.licenses.lgpl3;
     maintainers = with lib.maintainers; [ benley ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "djinterop" ];
   };
 })
