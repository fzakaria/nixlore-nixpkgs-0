From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] small fixes
Date: Tue, 25 Nov 2025 18:48:50 +0000
Message-ID: <465019.patch.934be4a927d6@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/934be4a927d6e595c07d59703eab47f342dbf6c2
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index 0787e8b1060d..85de2407cf0a 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -10,6 +10,7 @@
   sqlite,
   alsa-lib,
   libepoxy,
+  libpulseaudio,
 }:
 let
   # MDK SDK required by fvp plugin
@@ -46,6 +47,7 @@ flutter335.buildFlutterApplication {
     sqlite
     alsa-lib
     libepoxy
+    libpulseaudio
   ];
 
   # Git dependencies from pubspec.lock.json
@@ -146,15 +148,9 @@ flutter335.buildFlutterApplication {
   };
 
   postInstall = ''
-    # Install icon
-    for size in 16 32 48 64 128 256 512; do
-      install -Dm644 assets/icon/icon-''${size}x''${size}.png \
-        $out/share/icons/hicolor/''${size}x''${size}/apps/fladder.png
-    done
-    
-    # Fallback to a main icon if specific sizes don't exist
-    install -Dm644 assets/icon/icon.png \
-      $out/share/icons/hicolor/256x256/apps/fladder.png || true
+    # Install SVG icon
+    install -Dm644 icons/fladder_icon.svg \
+      $out/share/icons/hicolor/scalable/apps/fladder.svg
   '';
 
   desktopItems = [
