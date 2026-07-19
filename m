From: "MATE-linux" <mdontsov2010@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] extera-next: misc fixes and switch to finalAttrs
Date: Sun, 19 Jul 2026 16:15:10 +0000
Message-ID: <543540.patch.51ca8ec746e2@nixpkgs.nixlore.dev>
In-Reply-To: <543540@nixpkgs.nixlore.dev>
References: <543540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543540/commits/51ca8ec746e2d42f3f9961d7ee6ff3e9d2770981
X-GitHub-Login: MATE-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extera-next/package.nix | 79 +++++++++++++------------
 1 file changed, 40 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/ex/extera-next/package.nix b/pkgs/by-name/ex/extera-next/package.nix
index 6230309925c9..832686aced48 100644
--- a/pkgs/by-name/ex/extera-next/package.nix
+++ b/pkgs/by-name/ex/extera-next/package.nix
@@ -9,34 +9,34 @@
   flutter341,
   pulseaudio,
   webkitgtk_4_1,
-  copyDesktopItems,
   makeDesktopItem,
+  pkg-config,
+  gst_all_1,
+  keybinder3,
+  libsecret,
+  patchelf,
 
   callPackage,
-  vodozemac-wasm ? callPackage ./vodozemac-wasm.nix { flutter = flutter341; },
-
+  # A web version will be prepared later
+  #vodozemac-wasm ? callPackage ./vodozemac-wasm.nix { flutter = flutter341; },
   targetFlutterPlatform ? "linux",
-  gst_all_1,
-  keybinder3,
 }:
-
 let
-  libwebrtcRpath = lib.makeLibraryPath [
-    libgbm
-    libdrm
-  ];
-  pubspecLock = lib.importJSON ./pubspec.lock.json;
-  libwebrtc = fetchzip {
-    url = "https://github.com/flutter-webrtc/flutter-webrtc/releases/download/v1.4.0/libwebrtc.zip";
-    sha256 = "sha256-OvqUF6RuytDorJE+C58EnIxPHfcphs8iPiPjt7SDrU0=";
-  };
+    libwebrtcRpath = lib.makeLibraryPath [
+      libgbm
+      libdrm
+    ];
+    libwebrtc = fetchzip {
+      url = "https://github.com/flutter-webrtc/flutter-webrtc/releases/download/v1.4.0/libwebrtc.zip";
+      sha256 = "sha256-OvqUF6RuytDorJE+C58EnIxPHfcphs8iPiPjt7SDrU0=";
+    };
 in
 flutter341.buildFlutterApplication (
-  rec {
+  finalAttrs: {
     pname = "extera-next";
     version = "unstable-2026-07-17";
-    # this parameters brake build:
-    # strictDeps = true;
+    strictDeps = true;
+    # flutter.buildApplication does not support this parameter; the build fails with an error: > ln: failed to create symbolic link 'pubspec.lock' -> '': No such file or directory
     # __structuredAttrs = true;
 
     src = fetchFromGitHub {
@@ -45,19 +45,18 @@ flutter341.buildFlutterApplication (
       rev = "33a075b212f84e37b6e9587e4d465088c23131ae";
       sha256 = "sha256-u1eTuzhzHae0P3VK8KOo87cIvu++a4Hj3w6r9nWNcvY=";
     };
-
-    inherit pubspecLock;
-
-    patches = [
-      ./fix-matrix.patch
-    ];
-
     gitHashes = {
       "android_system_font" = "sha256-mzbZ+joDw9E0PTFwqehiynMcWxAG5W5H+BZrWbpovBg=";
       "flutter_typeahead" = "sha256-ZGXbbEeSddrdZOHcXE47h3Yu3w6oV7q+ZnO6GyW7Zg8=";
       "matrix" = "sha256-3/CVjZgj7opQoHnQy4U7Az6DFjy+gZCawCkB+1Tv2Sg=";
     };
 
+    patches = [
+      ./fix-matrix.patch
+    ];
+
+    pubspecLock = lib.importJSON ./pubspec.lock.json;
+
     inherit targetFlutterPlatform;
 
     flutterBuildFlags = [
@@ -79,14 +78,18 @@ flutter341.buildFlutterApplication (
   }
   // lib.optionalAttrs (targetFlutterPlatform == "linux") {
     nativeBuildInputs = [
+      pkg-config
       imagemagick
-      copyDesktopItems
+      patchelf
+    ];
+
+    buildInputs = [
       webkitgtk_4_1
+      libsecret
+      keybinder3
       gst_all_1.gstreamer
       gst_all_1.gst-plugins-base
-      keybinder3
     ];
-
     runtimeDependencies = [ pulseaudio ];
 
     env.NIX_LDFLAGS = "-rpath-link ${libwebrtcRpath}";
@@ -120,34 +123,32 @@ flutter341.buildFlutterApplication (
               --replace-fail "\''${CMAKE_CURRENT_LIST_DIR}/downloads/libwebrtc.zip" ${libwebrtc}
               ln -s ${libwebrtc} third_party/libwebrtc
           '';
-
           installPhase = ''
             runHook preInstall
-
-            mkdir $out
+            mkdir -p $out
             cp -r ./* $out/
-
             runHook postInstall
           '';
+
         };
     };
 
     postInstall = ''
       FAV=$out/app/extera-next/data/flutter_assets/assets/favicon.png
-      ICO=$out/share/icons
 
       for size in 24 32 42 64 128 256 512; do
-        D=$ICO/hicolor/''${size}x''${size}/apps
+        D=$out/share/icons/hicolor/''${size}x''${size}/apps
         mkdir -p $D
         magick $FAV -resize ''${size}x''${size} $D/extera-next.png
       done
 
       patchelf --add-rpath ${libwebrtcRpath} $out/app/extera-next/lib/libwebrtc.so
+      mv $out/bin/extera_next $out/bin/extera-next
     '';
   }
-  // lib.optionalAttrs (targetFlutterPlatform == "web") {
-    preBuild = ''
-      cp -r ${vodozemac-wasm}/* ./assets/vodozemac/
-    '';
-  }
+  #// lib.optionalAttrs (targetFlutterPlatform == "web") {
+  #  preBuild = ''
+  #    cp -r ${vodozemac-wasm}/* ./assets/vodozemac/
+  #  '';
+  #}
 )
