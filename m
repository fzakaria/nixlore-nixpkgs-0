From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubberband: fix build on platforms without openjdk
Date: Tue, 17 Nov 2026 10:47:06 +0000
Message-ID: <589457.patch.4a39fa0e745c@nixpkgs.nixlore.dev>
In-Reply-To: <589457@nixpkgs.nixlore.dev>
References: <589457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589457/commits/4a39fa0e745c8e9c5d5b5c735832981d736ad26a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubberband/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
index 37d0efb578b7..9291a450d5f3 100644
--- a/pkgs/by-name/ru/rubberband/package.nix
+++ b/pkgs/by-name/ru/rubberband/package.nix
@@ -13,6 +13,7 @@
   meson,
   ninja,
   boost,
+  enableJri ? lib.meta.availableOn stdenv.buildPlatform jdk_headless,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isx86_32) [
+  ++ lib.optionals enableJri [
     jdk_headless
   ];
 
@@ -59,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    (lib.mesonEnable "jni" (!stdenv.hostPlatform.isx86_32))
+    (lib.mesonEnable "jni" enableJri)
     (lib.mesonEnable "ladspa" true)
     (lib.mesonEnable "lv2" true)
     (lib.mesonEnable "vamp" true)
