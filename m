From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cups: Add meta.pkgConfigModules, check it
Date: Mon, 28 Sep 2026 09:56:55 +0000
Message-ID: <567821.patch.13afc66133bf@nixpkgs.nixlore.dev>
In-Reply-To: <567821@nixpkgs.nixlore.dev>
References: <567821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567821/commits/13afc66133bf2abdfdd5d151bb64485572b6d286
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index dd12a5dcef57..38316853bcef 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   pkg-config,
   removeReferencesTo,
+  testers,
   zlib,
   libjpeg,
   libpng,
@@ -177,6 +178,11 @@ stdenv.mkDerivation (finalAttrs: {
       printing-service-notcp
       printing-socket-notcp
       ;
+
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
   };
 
   meta = {
@@ -185,5 +191,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "cups" ];
   };
 })
