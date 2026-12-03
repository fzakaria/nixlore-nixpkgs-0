From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] methane: 2.1.0 -> 3.0.3
Date: Thu, 03 Dec 2026 20:59:22 +0000
Message-ID: <597208.patch.2ecdeacbe402@nixpkgs.nixlore.dev>
In-Reply-To: <597208@nixpkgs.nixlore.dev>
References: <597208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597208/commits/2ecdeacbe402bb484ce8197e7baffb01d60ec7ba
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/methane/package.nix | 99 ++++++++++++++++-------------
 1 file changed, 56 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/me/methane/package.nix b/pkgs/by-name/me/methane/package.nix
index 810c583f7950..856730638872 100644
--- a/pkgs/by-name/me/methane/package.nix
+++ b/pkgs/by-name/me/methane/package.nix
@@ -2,77 +2,90 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pkg-config,
-  SDL2,
-  SDL2_image,
-  SDL2_mixer,
-  fontconfig,
-  freealut,
-  libglut,
-  gettext,
-  libGL,
-  libGLU,
-  openal,
-  quesoglc,
-  clanlib,
-  libxrender,
-  libmikmod,
   alsa-lib,
-  nix-update-script,
+  cmake,
+  copyDesktopItems,
+  libx11,
   libxinerama,
+  libxrender,
+  makeDesktopItem,
+  vulkan-headers,
+  vulkan-loader,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "methane";
-  version = "2.1.0";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
-    repo = "methane";
     owner = "rombust";
+    repo = "methane";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rByJqkhYsRuv0gTug+vP2qgkRY8TnX+Qx4/MbAmPTOU=";
+    hash = "sha256-1xD8ELUx0qowch9Q4gVP+6HAY8u0SA3io9g6FwPIx/s=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
-    gettext
-    pkg-config
+    cmake
+    copyDesktopItems
   ];
 
   buildInputs = [
-    SDL2
-    SDL2_image
-    SDL2_mixer
-    fontconfig
-    freealut
-    libglut
-    libGL
-    libGLU
-    openal
-    quesoglc
-    clanlib
-    libxrender
-    libxinerama
-    libmikmod
     alsa-lib
+    libx11
+    libxinerama
+    libxrender
+    vulkan-headers
+    vulkan-loader
   ];
 
+  # Upstream has no install target
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin/ $out/share/methane/ $out/share/docs/
-    cp methane $out/bin
-    cp -r resources/* $out/share/methane/.
-    cp -r docs/* $out/share/docs/.
+
+    install -Dm755 methane -t $out/bin
+    mkdir -p $out/share/methane
+    cp -r ../resources/. $out/share/methane
+
+    for size in 24 48 128 256; do
+      install -Dm644 ../icons/icon''${size}x$size.png \
+        $out/share/icons/hicolor/''${size}x$size/apps/methane.png
+    done
+
     runHook postInstall
   '';
 
+  # Loaded with dlopen
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]} $out/bin/methane
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "methane";
+      exec = "methane";
+      icon = "methane";
+      desktopName = "Super Methane Brothers";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Game"
+        "ArcadeGame"
+      ];
+    })
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://github.com/rombust/methane";
     description = "Clone of Taito's Bubble Bobble arcade game released for Amiga in 1993 by Apache Software";
-    mainProgram = "methane";
-    license = lib.licenses.gpl2Only;
+    homepage = "https://github.com/rombust/methane";
+    changelog = "https://github.com/rombust/methane/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
     maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
+    mainProgram = "methane";
+    platforms = lib.platforms.linux;
   };
 })
