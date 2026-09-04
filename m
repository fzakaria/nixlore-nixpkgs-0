From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libck: modernize
Date: Fri, 04 Sep 2026 02:16:58 +0000
Message-ID: <559723.patch.99fadae3f722@nixpkgs.nixlore.dev>
In-Reply-To: <559723@nixpkgs.nixlore.dev>
References: <559723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559723/commits/99fadae3f7225c11a7886b821d1625f5d0fb1cc3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libck/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libck/package.nix b/pkgs/by-name/li/libck/package.nix
index 8a0bf0557257..16f0e52d24b1 100644
--- a/pkgs/by-name/li/libck/package.nix
+++ b/pkgs/by-name/li/libck/package.nix
@@ -2,17 +2,21 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ck";
   version = "0.7.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "concurrencykit";
     repo = "ck";
-    rev = finalAttrs.version;
-    sha256 = "sha256-lxJ8WsZ3pBGf4sFYj5+tR37EYDZqpksaoohiIKA4pRI=";
+    tag = finalAttrs.version;
+    hash = "sha256-lxJ8WsZ3pBGf4sFYj5+tR37EYDZqpksaoohiIKA4pRI=";
   };
 
   postPatch = ''
@@ -27,6 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontDisableStatic = true;
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
   meta = {
     description = "High-performance concurrency research library";
     longDescription = ''
@@ -36,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
       asl20
       bsd2
     ];
+    pkgConfigModules = [ "ck" ];
     homepage = "https://concurrencykit.org/";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
