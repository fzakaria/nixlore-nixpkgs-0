From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ppsspp: 1.20.4 -> 2.0
Date: Thu, 10 Dec 2026 00:00:33 +0000
Message-ID: <600103.patch.49c9cd945a82@nixpkgs.nixlore.dev>
In-Reply-To: <600103@nixpkgs.nixlore.dev>
References: <600103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600103/commits/49c9cd945a82fd48d5931e9444d96e2f5ec93417
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppsspp/package.nix | 118 ++++++++---------------------
 pkgs/top-level/aliases.nix         |   3 +
 pkgs/top-level/all-packages.nix    |  30 --------
 3 files changed, 34 insertions(+), 117 deletions(-)

diff --git a/pkgs/by-name/pp/ppsspp/package.nix b/pkgs/by-name/pp/ppsspp/package.nix
index cdd6e34849dd..44d03a388418 100644
--- a/pkgs/by-name/pp/ppsspp/package.nix
+++ b/pkgs/by-name/pp/ppsspp/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
-  SDL2,
+  sdl3,
+  sdl3-ttf,
   cmake,
   copyDesktopItems,
   fetchFromGitHub,
   ffmpeg_6,
   glew,
   libffi,
-  libsForQt5,
   libzip,
   libx11,
   makeDesktopItem,
@@ -19,35 +19,23 @@
   vulkan-loader,
   wayland,
   zlib,
+  fribidi,
+  fontconfig,
 
-  enableQt ? false,
-  enableVulkan ? true,
-  forceWayland ? false,
   useSystemFfmpeg ? false,
   useSystemSnappy ? true,
 }:
 
-let
-  # experimental, see https://github.com/hrydgard/ppsspp/issues/13845
-  vulkanWayland = enableVulkan && forceWayland;
-  inherit (libsForQt5) qtbase qtmultimedia wrapQtAppsHook;
-in
-# Only SDL frontend needs to specify whether to use Wayland
-assert forceWayland -> !enableQt;
 stdenv.mkDerivation (finalAttrs: {
-  pname =
-    "ppsspp"
-    + lib.optionalString enableQt "-qt"
-    + lib.optionalString (!enableQt) "-sdl"
-    + lib.optionalString forceWayland "-wayland";
-  version = "1.20.4";
+  pname = "ppsspp";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "hrydgard";
     repo = "ppsspp";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-SWGlclmKXLLMYMmdfXyp4/g/mB4KKSIJdB5M9GW9HzI=";
+    hash = "sha256-xRaFRH1BvMO3gMxl6u0Baa0wDX4CUI2L+XsWSmB8oTE=";
   };
 
   patches = lib.optionals useSystemFfmpeg [
@@ -65,41 +53,33 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     pkg-config
     python3
-  ]
-  ++ lib.optionals enableQt [ wrapQtAppsHook ];
+  ];
 
   buildInputs = [
-    SDL2
+    fontconfig
+    fribidi
+    sdl3
+    sdl3-ttf
+    libffi
     libx11
     glew
     libzip
     zlib
+    vulkan-loader
+    wayland
   ]
   ++ lib.optionals useSystemFfmpeg [
     ffmpeg_6
   ]
   ++ lib.optionals useSystemSnappy [
     snappy
-  ]
-  ++ lib.optionals enableQt [
-    qtbase
-    qtmultimedia
-  ]
-  ++ lib.optionals enableVulkan [ vulkan-loader ]
-  ++ lib.optionals vulkanWayland [
-    wayland
-    libffi
   ];
 
-  dontWrapQtApps = true;
-
   cmakeFlags = [
-    (lib.cmakeBool "HEADLESS" (!enableQt))
+    (lib.cmakeBool "HEADLESS" true)
     (lib.cmakeBool "USE_SYSTEM_FFMPEG" useSystemFfmpeg)
     (lib.cmakeBool "USE_SYSTEM_LIBZIP" true)
     (lib.cmakeBool "USE_SYSTEM_SNAPPY" useSystemSnappy)
-    (lib.cmakeBool "USE_WAYLAND_WSI" vulkanWayland)
-    (lib.cmakeBool "USING_QT_UI" enableQt)
     (lib.cmakeFeature "OpenGL_GL_PREFERENCE" "GLVND")
   ];
 
@@ -117,61 +97,25 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  installPhase = lib.concatStringsSep "\n" (
-    [
-      "runHook preInstall"
-    ]
-    ++ [
-      "mkdir -p $out/share/{applications,ppsspp/bin,icons}"
-    ]
-    ++ (
-      if enableQt then
-        [
-          "install -Dm555 PPSSPPQt $out/share/ppsspp/bin/"
-        ]
-      else
-        [
-          "install -Dm555 PPSSPPHeadless $out/share/ppsspp/bin/"
-          "makeWrapper $out/share/ppsspp/bin/PPSSPPHeadless $out/bin/ppsspp-headless"
-          "install -Dm555 PPSSPPSDL $out/share/ppsspp/bin/"
-        ]
-    )
-    ++ [
-      "mv assets $out/share/ppsspp"
-      "mv ../icons/hicolor $out/share/icons"
-    ]
-    ++ [
-      "runHook postInstall"
-    ]
-  );
+  installPhase = ''
+    runHook preInstall
 
-  postFixup =
-    let
-      wrapperArgs = lib.concatStringsSep " " (
-        lib.optionals enableVulkan [
-          "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}"
-        ]
-        ++ (
-          if enableQt then
-            [
-              "\${qtWrapperArgs[@]}"
-            ]
-          else
-            [
-              "--set SDL_VIDEODRIVER ${if forceWayland then "wayland" else "x11"}"
-            ]
-        )
-      );
-      binToBeWrapped = if enableQt then "PPSSPPQt" else "PPSSPPSDL";
-    in
-    "makeWrapper $out/share/ppsspp/bin/${binToBeWrapped} $out/bin/ppsspp ${wrapperArgs}";
+    mkdir -p $out/share/{applications,ppsspp/bin,icons}
+    install -Dm555 PPSSPPHeadless $out/share/ppsspp/bin/
+    makeWrapper $out/share/ppsspp/bin/PPSSPPHeadless $out/bin/ppsspp-headless
+    install -Dm555 PPSSPPSDL $out/share/ppsspp/bin/
+    mv assets $out/share/ppsspp
+    mv ../icons/hicolor $out/share/icons
+    makeWrapper $out/share/ppsspp/bin/PPSSPPSDL $out/bin/ppsspp --prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [ vulkan-loader ]
+    }''';
+
+    runHook postInstall
+  '';
 
   meta = {
     homepage = "https://www.ppsspp.org/";
-    description =
-      "HLE Playstation Portable emulator, written in C++ ("
-      + (if enableQt then "Qt" else "SDL + headless")
-      + ")";
+    description = "HLE Playstation Portable emulator, written in C++";
     longDescription = ''
       PPSSPP is a PSP emulator, which means that it can run games and other
       software that was originally made for the Sony PSP.
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 542e7cfe2974..d3a843987d93 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2342,6 +2342,9 @@ mapAliases {
   powerdns = throw "'powerdns' has been renamed to/replaced by 'pdns'"; # Converted to throw 2025-10-27
   powwow = throw "'powwow' has been removed, since it's unmaintained since 2021 and doesn't build with glibc 2.42"; # Added 2025-09-28
   pplatex = throw "'pplatex' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-09-17
+  ppsspp-qt = ppsspp; # Added 2026-12-10
+  ppsspp-sdl = ppsspp; # Added 2026-12-10
+  ppsspp-sdl-wayland = ppsspp; # Added 2026-12-10
   pqos-wrapper = throw "'pqos-wrapper' has been removed, since it's unmaintained since 2022 and archived upstream"; # Added 2026-05-13
   prboom-plus = throw "'prboom-plus' has been removed since it is unmaintained upstream."; # Added 2025-09-14
   preload = throw "'preload' has been removed due to lack of usage and being broken since its introduction into nixpkgs"; # Added 2025-11-29
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b81ae5b6b9a9..dcadb5fd35c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1105,36 +1105,6 @@ with pkgs;
   fceux-qt5 = fceux.override { ___qtVersion = "5"; };
   fceux-qt6 = fceux.override { ___qtVersion = "6"; };
 
-  ppsspp-sdl =
-    let
-      argset = {
-        enableQt = false;
-        enableVulkan = true;
-        forceWayland = false;
-      };
-    in
-    ppsspp.override argset;
-
-  ppsspp-sdl-wayland =
-    let
-      argset = {
-        enableQt = false;
-        enableVulkan = false; # https://github.com/hrydgard/ppsspp/issues/13845
-        forceWayland = true;
-      };
-    in
-    ppsspp.override argset;
-
-  ppsspp-qt =
-    let
-      argset = {
-        enableQt = true;
-        enableVulkan = false; # https://github.com/hrydgard/ppsspp/issues/11628
-        forceWayland = false;
-      };
-    in
-    ppsspp.override argset;
-
   py65 = with python3.pkgs; toPythonApplication py65;
 
   rmg-wayland = callPackage ../by-name/rm/rmg/package.nix {
