From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] duktape: add pkgConfigModules and testMetaPkgConfig
Date: Fri, 20 Nov 2026 11:54:23 +0000
Message-ID: <590830.patch.83cc0e21bba8@nixpkgs.nixlore.dev>
In-Reply-To: <590830@nixpkgs.nixlore.dev>
References: <590830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590830/commits/83cc0e21bba8514113f67549f439e0e17829409c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duktape/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/du/duktape/package.nix b/pkgs/by-name/du/duktape/package.nix
index c45240c48c91..3f86a034a446 100644
--- a/pkgs/by-name/du/duktape/package.nix
+++ b/pkgs/by-name/du/duktape/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fixDarwinDylibNames,
   validatePkgConfig,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests = lib.optionalAttrs (!stdenv.hostPlatform.isStatic) {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -54,5 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.fgaz ];
     mainProgram = "duk";
     platforms = lib.platforms.all;
+  }
+  // lib.optionalAttrs (!stdenv.hostPlatform.isStatic) {
+    pkgConfigModules = [ "duktape" ];
   };
 })
