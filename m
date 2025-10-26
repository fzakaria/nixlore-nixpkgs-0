From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forge-mtg: fix audio support in forge-adventure mode
Date: Sun, 26 Oct 2025 18:11:51 +0000
Message-ID: <455956.patch.ae9ac990c7aa@nixpkgs.nixlore.dev>
In-Reply-To: <455956@nixpkgs.nixlore.dev>
References: <455956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455956/commits/ae9ac990c7aafb3d2ddf33a4db5eaee85a4ca12c
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The forge-adventure executable uses LWJGL3 backend which requires native
audio libraries for sound playback.

This change adds alsa-lib to the library path for forge-adventure,
enabling proper audio functionality.
---
 pkgs/by-name/fo/forge-mtg/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
index dba8c1a69e88..750be8e31532 100644
--- a/pkgs/by-name/fo/forge-mtg/package.nix
+++ b/pkgs/by-name/fo/forge-mtg/package.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   openjdk,
   libGL,
+  alsa-lib,
   makeDesktopItem,
   copyDesktopItems,
   imagemagick,
@@ -106,7 +107,12 @@ maven.buildMavenPackage {
       chmod 555 $out/share/forge/$commandToInstall.sh
       PREFIX_CMD=""
       if [ "$commandToInstall" = "forge-adventure" ]; then
-        PREFIX_CMD="--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL ]}"
+        PREFIX_CMD="--prefix LD_LIBRARY_PATH : ${
+          lib.makeLibraryPath [
+            libGL
+            alsa-lib
+          ]
+        }"
       fi
 
       makeWrapper $out/share/forge/$commandToInstall.sh $out/bin/$commandToInstall \
