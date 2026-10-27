From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] naps2: 8.5.1 -> 8.6.0
Date: Tue, 27 Oct 2026 02:25:30 +0000
Message-ID: <579489.patch.337c7292c0fe@nixpkgs.nixlore.dev>
In-Reply-To: <579489@nixpkgs.nixlore.dev>
References: <579489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579489/commits/337c7292c0fe27397456b067e64e52f6b26f3014
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/cyanfish/naps2/releases/tag/v8.6.0
---
 pkgs/by-name/na/naps2/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
index 9b01438f9461..9588ec3f5e1f 100644
--- a/pkgs/by-name/na/naps2/package.nix
+++ b/pkgs/by-name/na/naps2/package.nix
@@ -15,13 +15,13 @@
 
 buildDotnetModule rec {
   pname = "naps2";
-  version = "8.5.1";
+  version = "8.6.0";
 
   src = fetchFromGitHub {
     owner = "cyanfish";
     repo = "naps2";
     tag = "v${version}";
-    hash = "sha256-oVgbz0MnvKpO59oVGxK2nKpJsWUbcN1rV4mqhawxIeg=";
+    hash = "sha256-FPWup4pvtIpbP1EyKdQzLAx1On3G7xB3yi+/ksRGrfM=";
   };
 
   patches = [
@@ -55,12 +55,11 @@ buildDotnetModule rec {
 
   postInstall = ''
     install -D NAPS2.Setup/config/linux/com.naps2.Naps2.desktop $out/share/applications/com.naps2.Naps2.desktop
-    install -D NAPS2.Lib/Icons/scanner-16-rev0.png $out/share/icons/hicolor/16x16/apps/com.naps2.Naps2.png
-    install -D NAPS2.Lib/Icons/scanner-32-rev2.png $out/share/icons/hicolor/32x32/apps/com.naps2.Naps2.png
-    install -D NAPS2.Lib/Icons/scanner-48-rev2.png $out/share/icons/hicolor/48x48/apps/com.naps2.Naps2.png
-    install -D NAPS2.Lib/Icons/scanner-64-rev2.png $out/share/icons/hicolor/64x64/apps/com.naps2.Naps2.png
-    install -D NAPS2.Lib/Icons/scanner-72-rev1.png $out/share/icons/hicolor/72x72/apps/com.naps2.Naps2.png
-    install -D NAPS2.Lib/Icons/scanner-128.png $out/share/icons/hicolor/128x128/apps/com.naps2.Naps2.png
+    for size in 16 32 48 128; do
+      install -D NAPS2.Lib/Icons/scanner_$size.png \
+        $out/share/icons/hicolor/"$size"x"$size"/apps/com.naps2.Naps2.png
+    done
+    install -D NAPS2.Lib/Icons/svg/scanner.svg $out/share/icons/hicolor/scalable/apps/com.naps2.Naps2.svg
     case "${stdenv.hostPlatform.system}" in
       x86_64-linux)
         chmod a+x $out/lib/naps2/_linux/tesseract
@@ -83,5 +82,4 @@ buildDotnetModule rec {
     platforms = lib.platforms.linux;
     mainProgram = "naps2";
   };
-
 }
