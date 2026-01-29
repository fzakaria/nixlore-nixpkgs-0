From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libbluray: clean up
Date: Thu, 29 Jan 2026 00:24:02 +0000
Message-ID: <484913.patch.07634f6d1aec@nixpkgs.nixlore.dev>
In-Reply-To: <484913@nixpkgs.nixlore.dev>
References: <484913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484913/commits/07634f6d1aec32ff969701682e2fc78f54a2e41a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbluray/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
index 7139008ec761..5e6fc44f0581 100644
--- a/pkgs/by-name/li/libbluray/package.nix
+++ b/pkgs/by-name/li/libbluray/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  callPackage,
   stdenv,
   fetchurl,
   pkg-config,
@@ -71,6 +70,13 @@ stdenv.mkDerivation rec {
     ++ lib.optional (!withMetadata) "-dlibxml2=disabled"
     ++ lib.optional (!withFonts) "-Dfreetype=disabled";
 
+  passthru = {
+    tests = {
+      # Verify the "full" package when verifying changes to this package
+      inherit libbluray-full;
+    };
+  };
+
   meta = {
     homepage = "http://www.videolan.org/developers/libbluray.html";
     description = "Library to access Blu-Ray disks for video playback";
@@ -78,11 +84,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.amarshall ];
     platforms = lib.platforms.unix;
   };
-
-  passthru = {
-    tests = {
-      # Verify the "full" package when verifying changes to this package
-      inherit libbluray-full;
-    };
-  };
 }
