From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agi: migrate to finalAttrs
Date: Wed, 03 Jun 2026 18:36:59 +0000
Message-ID: <527685.patch.67ed43b67493@nixpkgs.nixlore.dev>
In-Reply-To: <527685@nixpkgs.nixlore.dev>
References: <527685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527685/commits/67ed43b6749365627efc3e33e5b6012e415954cd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/ag/agi/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ag/agi/package.nix b/pkgs/by-name/ag/agi/package.nix
index 2b4f1c180195..e6476419c846 100644
--- a/pkgs/by-name/ag/agi/package.nix
+++ b/pkgs/by-name/ag/agi/package.nix
@@ -13,13 +13,13 @@
   android-tools,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "agi";
   version = "3.3.1";
 
   src = fetchzip {
-    url = "https://github.com/google/agi/releases/download/${version}/agi-${version}-linux.zip";
-    sha256 = "sha256-Yawl6InBYSWNw3clHyGAeC2PVfXEzWmbd6vcYrqAPO0=";
+    url = "https://github.com/google/agi/releases/download/${finalAttrs.version}/agi-${finalAttrs.version}-linux.zip";
+    hash = "sha256-Yawl6InBYSWNw3clHyGAeC2PVfXEzWmbd6vcYrqAPO0=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +39,7 @@ stdenvNoCC.mkDerivation rec {
     cp -r lib $out
 
     for i in 16 32 48 64 96 128 256 512 1024; do
-      install -D ${src}/icon.png $out/share/icons/hicolor/''${i}x$i/apps/agi.png
+      install -D ${finalAttrs.src}/icon.png $out/share/icons/hicolor/''${i}x$i/apps/agi.png
     done
 
     runHook postInstall
@@ -71,7 +71,7 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "Android GPU Inspector";
     homepage = "https://gpuinspector.dev";
-    changelog = "https://github.com/google/agi/releases/tag/v${version}";
+    changelog = "https://github.com/google/agi/releases/tag/v${finalAttrs.version}";
     platforms = [ "x86_64-linux" ];
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ kashw2 ];
@@ -80,4 +80,4 @@ stdenvNoCC.mkDerivation rec {
       binaryNativeCode
     ];
   };
-}
+})
