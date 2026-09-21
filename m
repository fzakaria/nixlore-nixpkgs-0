From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/44] psst: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:20 +0000
Message-ID: <565437.patch.1f7f634f41d7@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/1f7f634f41d7cec0dedf6f54e0fd9a7bb2a9f135
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psst/package.nix | 36 ++++++++++++++++++--------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ps/psst/package.nix b/pkgs/by-name/ps/psst/package.nix
index 03302efe4745..b728d6080eae 100644
--- a/pkgs/by-name/ps/psst/package.nix
+++ b/pkgs/by-name/ps/psst/package.nix
@@ -10,6 +10,7 @@
   lib,
   libclang,
   makeDesktopItem,
+  copyDesktopItems,
   nix-update-script,
   pango,
   pkg-config,
@@ -17,20 +18,6 @@
   stdenv,
 }:
 
-let
-  desktopItem = makeDesktopItem {
-    categories = [
-      "Audio"
-      "AudioVideo"
-    ];
-    comment = "Spotify client with native GUI written in Rust, without Electron";
-    desktopName = "Psst";
-    exec = "psst-gui %U";
-    icon = "psst";
-    name = "Psst";
-    startupWMClass = "psst-gui";
-  };
-in
 rustPlatform.buildRustPackage {
   pname = "psst";
   version = "0-unstable-2026-08-18";
@@ -51,7 +38,10 @@ rustPlatform.buildRustPackage {
     LIBCLANG_PATH = "${lib.getLib libclang}/lib";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+  ];
 
   buildInputs = [
     atk
@@ -71,9 +61,23 @@ rustPlatform.buildRustPackage {
     ./make-build-reproducible.patch
   ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      categories = [
+        "Audio"
+        "AudioVideo"
+      ];
+      comment = "Spotify client with native GUI written in Rust, without Electron";
+      desktopName = "Psst";
+      exec = "psst-gui %U";
+      icon = "psst";
+      name = "Psst";
+      startupWMClass = "psst-gui";
+    })
+  ];
+
   postInstall = ''
     install -Dm644 psst-gui/assets/logo_512.png -t $out/share/icons/hicolor/512x512/apps/psst.png
-    install -Dm644 ${desktopItem}/share/applications/* -t $out/share/applications
   '';
 
   passthru.updateScript = nix-update-script {
