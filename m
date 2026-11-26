From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] m17n_lib: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 20:31:59 +0000
Message-ID: <593824.patch.1d3eed4de073@nixpkgs.nixlore.dev>
In-Reply-To: <593824@nixpkgs.nixlore.dev>
References: <593824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593824/commits/1d3eed4de0731533fede8bb5d7f59869d195e97c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m1/m17n_lib/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/m1/m17n_lib/package.nix b/pkgs/by-name/m1/m17n_lib/package.nix
index 913fc0b4364a..7ba11be986c0 100644
--- a/pkgs/by-name/m1/m17n_lib/package.nix
+++ b/pkgs/by-name/m1/m17n_lib/package.nix
@@ -5,6 +5,7 @@
   m17n_db,
   autoreconfHook,
   pkg-config,
+  testers,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "m17n-lib";
@@ -27,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -34,5 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Multilingual text processing library (runtime)";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
+    pkgConfigModules = [
+      "m17n-core"
+      "m17n-flt"
+      "m17n-gui"
+      "m17n-shell"
+    ];
   };
 })
