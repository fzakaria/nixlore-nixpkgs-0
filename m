From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lunasvg: use pkgConfigCheckHook
Date: Wed, 14 Oct 2026 06:57:07 +0000
Message-ID: <573917.patch.51ea1624cb27@nixpkgs.nixlore.dev>
In-Reply-To: <573917@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917/commits/51ea1624cb27e0e60aa3505181163010eda8d39a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/lu/lunasvg/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lu/lunasvg/package.nix b/pkgs/by-name/lu/lunasvg/package.nix
index 8ec0a56359a0..b39492b5d8f4 100644
--- a/pkgs/by-name/lu/lunasvg/package.nix
+++ b/pkgs/by-name/lu/lunasvg/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   plutovg,
+  pkgConfigCheckHook,
   testers,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -35,11 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_LIBDIR=lib"
   ];
 
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [ "lunasvg" ];
+  doInstallCheck = true;
+
   passthru.tests = {
-    pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-      versionCheck = true;
-    };
     cmake-config = testers.hasCmakeConfigModules {
       package = finalAttrs.finalPackage;
       buildInputs = [ plutovg ];
@@ -54,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.eymeric ];
     platforms = lib.platforms.all;
-    pkgConfigModules = [ "lunasvg" ];
+    inherit (finalAttrs) pkgConfigModules;
     cmakeConfigModules = [ "lunasvg" ];
   };
 })
