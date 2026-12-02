From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mixing-station: add desktop entry
Date: Wed, 02 Dec 2026 13:07:04 +0000
Message-ID: <596596.patch.fde9dcac0457@nixpkgs.nixlore.dev>
In-Reply-To: <596596@nixpkgs.nixlore.dev>
References: <596596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596596/commits/fde9dcac0457bf1c73a107f41e58a91a683bf45d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixing-station/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/mi/mixing-station/package.nix b/pkgs/by-name/mi/mixing-station/package.nix
index 04130dd3ee01..595986a16349 100644
--- a/pkgs/by-name/mi/mixing-station/package.nix
+++ b/pkgs/by-name/mi/mixing-station/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchzip,
   makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
   unzip,
   jre,
   libGL,
@@ -33,7 +35,24 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    copyDesktopItems
     makeWrapper
+    unzip
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "mixing-station";
+      desktopName = "Mixing Station";
+      comment = "Remote control app for digital audio mixers";
+      exec = "mixing-station";
+      icon = "mixing-station";
+      categories = [
+        "AudioVideo"
+        "Audio"
+        "Mixer"
+      ];
+    })
   ];
 
   dontBuild = true;
@@ -69,6 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
             --prefix LD_LIBRARY_PATH : "${runtimeLibs}" \
             --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib" \
             --suffix PATH : "${lib.makeBinPath dialogTools}"
+      unzip -p mixing-station-desktop.jar html/favicon.png > mixing-station.png
+      install -Dm644 mixing-station.png "$out/share/pixmaps/mixing-station.png"
       runHook postInstall
     '';
 
