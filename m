From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] check: add testMetaPkgConfig
Date: Sat, 05 Sep 2026 11:06:29 +0000
Message-ID: <560163.patch.b1515ce062b9@nixpkgs.nixlore.dev>
In-Reply-To: <560163@nixpkgs.nixlore.dev>
References: <560163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560163/commits/b1515ce062b937fdab2828a1610de55ef12ab7a6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't run a checkPhase and the executable doesn't report the
package version, so this is at least something.
---
 pkgs/by-name/ch/check/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ch/check/package.nix b/pkgs/by-name/ch/check/package.nix
index 08252374e864..9177f9540137 100644
--- a/pkgs/by-name/ch/check/package.nix
+++ b/pkgs/by-name/ch/check/package.nix
@@ -2,6 +2,7 @@
   fetchurl,
   lib,
   stdenv,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Unit testing framework for C";
 
@@ -42,5 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl2Plus;
     mainProgram = "checkmk";
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "check" ];
   };
 })
