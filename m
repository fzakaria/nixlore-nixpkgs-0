From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kytea: enable strictDeps, __structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Sat, 05 Dec 2026 15:34:56 +0000
Message-ID: <597974.patch.a9c9ad03f3a5@nixpkgs.nixlore.dev>
In-Reply-To: <597974@nixpkgs.nixlore.dev>
References: <597974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597974/commits/a9c9ad03f3a5451e535a247b56f29b573c668a1f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ky/kytea/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ky/kytea/package.nix b/pkgs/by-name/ky/kytea/package.nix
index e0cd342abb54..efa2e086945e 100644
--- a/pkgs/by-name/ky/kytea/package.nix
+++ b/pkgs/by-name/ky/kytea/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,6 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     homepage = "http://www.phontron.com/kytea/";
     description = "General toolkit developed for analyzing text";
@@ -31,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "kytea" ];
   };
 
 })
