From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile_3_0: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 21:54:36 +0000
Message-ID: <593875.patch.bf0c92cc7d5c@nixpkgs.nixlore.dev>
In-Reply-To: <593875@nixpkgs.nixlore.dev>
References: <593875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593875/commits/bf0c92cc7d5cf9ca5c1afc6603bdc7e1ed463a7a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/guile/3.0.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
index c21cd0c5973a..b7eebf00f6c9 100644
--- a/pkgs/development/interpreters/guile/3.0.nix
+++ b/pkgs/development/interpreters/guile/3.0.nix
@@ -19,6 +19,7 @@
   writeScript,
   pkgsStatic,
   guileImportsCheckHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -155,7 +156,10 @@ stdenv.mkDerivation (finalAttrs: {
   setupHook = ./setup-hook-3.0.sh;
 
   passthru = {
-    tests.static = pkgsStatic.guile;
+    tests = {
+      static = pkgsStatic.guile;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
 
     effectiveVersion = lib.versions.majorMinor finalAttrs.version;
     siteCcacheDir = "lib/guile/${finalAttrs.passthru.effectiveVersion}/site-ccache";
@@ -192,5 +196,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "guile";
+    pkgConfigModules = [ "guile-3.0" ];
   };
 })
