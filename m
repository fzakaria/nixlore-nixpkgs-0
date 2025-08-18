From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] znc: add pkg-config test
Date: Mon, 18 Aug 2025 02:57:33 +0000
Message-ID: <434621.patch.fd0f571037c4@nixpkgs.nixlore.dev>
In-Reply-To: <434621@nixpkgs.nixlore.dev>
References: <434621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434621/commits/fd0f571037c4b7b4204218db51bdefd16bebab5d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/applications/networking/znc/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/znc/default.nix b/pkgs/applications/networking/znc/default.nix
index cd33498902e5..982b7d9cbc32 100644
--- a/pkgs/applications/networking/znc/default.nix
+++ b/pkgs/applications/networking/znc/default.nix
@@ -19,6 +19,7 @@
   zlib,
   withIPv6 ? true,
   withDebug ? false,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -66,6 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "Advanced IRC bouncer";
     homepage = "https://wiki.znc.in/ZNC";
@@ -75,5 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "znc" ];
   };
 })
