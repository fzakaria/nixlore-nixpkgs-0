From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] snowemu: modernize
Date: Wed, 11 Nov 2026 21:32:41 +0000
Message-ID: <586912.patch.af75ba28c8e3@nixpkgs.nixlore.dev>
In-Reply-To: <586912@nixpkgs.nixlore.dev>
References: <586912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586912/commits/af75ba28c8e3b04b39a593554725af07e64ca154
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowemu/package.nix | 100 ++++++++++++----------------
 1 file changed, 42 insertions(+), 58 deletions(-)

diff --git a/pkgs/by-name/sn/snowemu/package.nix b/pkgs/by-name/sn/snowemu/package.nix
index e95c7970f8bd..8509ba25a5bf 100644
--- a/pkgs/by-name/sn/snowemu/package.nix
+++ b/pkgs/by-name/sn/snowemu/package.nix
@@ -1,21 +1,19 @@
 {
   lib,
-  libgit2,
-  rustPlatform,
   fetchFromGitHub,
-  makeWrapper,
-  copyDesktopItems,
-  makeDesktopItem,
   alsa-lib,
-  pkg-config,
-  libxrandr,
-  libxi,
-  libxcursor,
+  libGL,
+  libgit2,
   libx11,
-  wayland,
+  libxcursor,
+  libxi,
   libxkbcommon,
-  libGL,
+  libxrandr,
   nix-update-script,
+  pkg-config,
+  python3,
+  rustPlatform,
+  wayland,
   zstd,
 }:
 
@@ -32,13 +30,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-BA4uCuluSfIGXwBxE2X6Gke0ITsYEPzKoFDwx6jRYsk=";
     fetchSubmodules = true;
   };
-  cargoHash = "sha256-C7rCx0g77R+1f0la+j3pVW0bShGPdJD3btAIYg3yzMw=";
 
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-    copyDesktopItems
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     alsa-lib
@@ -46,50 +39,41 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  postInstall = ''
-    install -Dm644 assets/snow_icon.png $out/share/icons/snowemu.png
+  cargoHash = "sha256-C7rCx0g77R+1f0la+j3pVW0bShGPdJD3btAIYg3yzMw=";
+
+  env.CARGO_PROFILE_RELEASE_LTO = "fat";
 
-    substituteInPlace assets/dev.thomasw.snow.metainfo.xml \
-      --replace-fail "snow.desktop" "snowemu.desktop" \
-      --replace-fail "/usr/share/icons/hicolor/1024x1024/apps/snow_icon.png" \
-        "$out/share/icons/snowemu.png"
-    install -Dm644 assets/dev.thomasw.snow.metainfo.xml \
-      $out/share/metainfo/dev.thomasw.snow.metainfo.xml
+  nativeCheckInputs = [ python3 ];
 
-    wrapProgram $out/bin/snowemu \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          libx11
-          libxcursor
-          libxrandr
-          libxi
-          wayland
-          libxkbcommon
-          libGL
-        ]
-      }
+  preCheck = ''
+    pushd testdata/m68000
+    python3 decode.py
+    popd
   '';
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "snowemu";
-      exec = "snowemu";
-      icon = "snowemu";
-      desktopName = "Snow Emulator";
-      comment = finalAttrs.meta.description;
-      genericName = "Vintage Macintosh emulator";
-      categories = [
-        "Game"
-        "Emulator"
-      ];
-      keywords = [
-        "macintosh"
-        "emulator"
-        "vintage"
-        "68k"
-      ];
-    })
-  ];
+  postInstall = ''
+    install -Dm644 assets/snow.desktop -t $out/share/applications
+    install -Dm644 assets/snow_icon.png -t $out/share/icons/hicolor/1024x1024/apps
+    install -Dm644 assets/dev.thomasw.snow.metainfo.xml -t $out/share/metainfo
+    substituteInPlace $out/share/metainfo/dev.thomasw.snow.metainfo.xml \
+      --replace-fail "/usr/share/icons" "$out/share/icons"
+  '';
+
+  postFixup = ''
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        libGL
+        libx11
+        libxcursor
+        libxi
+        libxkbcommon
+        libxrandr
+        wayland
+      ]
+    } $out/bin/snowemu
+  '';
+
+  cargoTestFlags = [ "--workspace" ];
 
   passthru.updateScript = nix-update-script { };
 
@@ -100,7 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       It currently emulates the Macintosh 128K, Macintosh 512K, Macintosh Plus, Macintosh SE, Macintosh Classic and Macintosh II.
     '';
     homepage = "https://snowemu.com/";
-    changelog = "https://github.com/twvd/snow/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/twvd/snow/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nulleric ];
     platforms = lib.platforms.linux;
