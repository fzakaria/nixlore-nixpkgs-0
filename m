From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] odin2: add a desktop item
Date: Sun, 17 Aug 2025 09:05:22 +0000
Message-ID: <434419.patch.db2b914c5650@nixpkgs.nixlore.dev>
In-Reply-To: <434419@nixpkgs.nixlore.dev>
References: <434419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434419/commits/db2b914c5650141730db3cf35029f8c9edc42202
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin2/package.nix | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/od/odin2/package.nix b/pkgs/by-name/od/odin2/package.nix
index b3f080ea8eb2..9209c499992d 100644
--- a/pkgs/by-name/od/odin2/package.nix
+++ b/pkgs/by-name/od/odin2/package.nix
@@ -15,6 +15,8 @@
   libXrandr,
   libGL,
   gcc-unwrapped,
+  copyDesktopItems,
+  makeDesktopItem,
   nix-update-script,
 }:
 
@@ -33,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -71,14 +74,35 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
-    mkdir -p $out/bin $out/lib/vst3 $out/lib/lv2 $out/lib/clap
+    mkdir -p $out/bin $out/lib/vst3 $out/lib/lv2 $out/lib/clap $out/share/icons/hicolor/512x512/apps
     cd Odin2_artefacts/Release
     cp Standalone/Odin2 $out/bin
     cp -r VST3/Odin2.vst3 $out/lib/vst3
     cp -r LV2/Odin2.lv2 $out/lib/lv2
     cp -r CLAP/Odin2.clap $out/lib/clap
+    # There’s no application icon, so the vendor’s logo will have to do.
+    cp $src/manual/graphics/logo.png $out/share/icons/hicolor/512x512/apps/odin2.png
+    copyDesktopItems
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Odin2";
+      desktopName = "Odin 2";
+      comment = "Odin 2 Free Synthesizer";
+      icon = "odin2";
+      startupNotify = true;
+      categories = [
+        "AudioVideo"
+        "Audio"
+        "Midi"
+        "Music"
+      ];
+      dbusActivatable = false;
+      exec = "Odin2";
+    })
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
