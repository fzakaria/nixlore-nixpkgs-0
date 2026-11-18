From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libksba: add pkgConfigModules and testMetaPkgConfig
Date: Wed, 18 Nov 2026 14:22:48 +0000
Message-ID: <589935.patch.395b22366180@nixpkgs.nixlore.dev>
In-Reply-To: <589935@nixpkgs.nixlore.dev>
References: <589935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589935/commits/395b2236618006d9b8a39f730cb05afeb8779355
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libksba/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libksba/package.nix b/pkgs/by-name/li/libksba/package.nix
index e9483b3d6a21..ecece63dc635 100644
--- a/pkgs/by-name/li/libksba/package.nix
+++ b/pkgs/by-name/li/libksba/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   gettext,
   libgpg-error,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     rmdir --ignore-fail-on-non-empty $out/bin
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -47,5 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     maintainers = [ ];
     license = lib.licenses.lgpl3;
+    pkgConfigModules = [ "ksba" ];
   };
 })
