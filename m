From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rubberband: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 12:54:48 +0000
Message-ID: <593605.patch.a79dbe45b406@nixpkgs.nixlore.dev>
In-Reply-To: <593605@nixpkgs.nixlore.dev>
References: <593605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593605/commits/a79dbe45b40668bd9e532ea1f04b760a080b2a2e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubberband/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
index 4dc3f70367d2..42723135ac93 100644
--- a/pkgs/by-name/ru/rubberband/package.nix
+++ b/pkgs/by-name/ru/rubberband/package.nix
@@ -13,6 +13,7 @@
   meson,
   ninja,
   boost,
+  testers,
   enableJri ? lib.meta.availableOn stdenv.buildPlatform jdk_headless,
 }:
 
@@ -74,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -83,5 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.jopejoe1 ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "rubberband" ];
   };
 })
