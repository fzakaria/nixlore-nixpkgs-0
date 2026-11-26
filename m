From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/93] obs-studio-plugins.input-overlay: 5.1.0-unstable-2025-09-23 -> 5.1.3
Date: Thu, 26 Nov 2026 10:36:53 +0000
Message-ID: <593545.patch.e8deccad0f07@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/e8deccad0f07ead9afe568940e991dd3ed7d7873
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../obs-studio/plugins/input-overlay.nix      | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
index 8f94f1e2b232..13338b55b514 100644
--- a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
+++ b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
@@ -5,6 +5,7 @@
   cmake,
   pkg-config,
   ninja,
+  kdePackages,
   obs-studio,
   qt6,
   libxt,
@@ -18,17 +19,23 @@
   libxkbcommon,
   libxkbfile,
   sdl3,
+  libinput,
+  libxrandr,
+  udev,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-input-overlay";
-  version = "5.1.0-unstable-2025-09-23";
+  version = "5.1.3";
 
   src = fetchFromGitHub {
     owner = "univrsal";
     repo = "input-overlay";
-    rev = "4d62e7d0c55f8ff62c3a0e7b1a8f3092086b23b7";
-    hash = "sha256-cUULaOoV4fffEvsHkcG3lnFCIHSvnv3LHg+SDuuVLao=";
+    tag = finalAttrs.version;
+    hash = "sha256-ilhb2bLC7844FDhOoTXJ4JF4RoAjrs2Cb8QPnwVUPV8=";
     fetchSubmodules = true;
   };
 
@@ -36,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     ninja
+    kdePackages.extra-cmake-modules
+    wayland-scanner
   ];
 
   buildInputs = [
@@ -52,6 +61,11 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxkbcommon
     libxkbfile
+    libinput
+    libxrandr
+    udev
+    wayland
+    wayland-protocols
   ];
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isx86 [
@@ -62,11 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i '/set(CMAKE_CXX_FLAGS "-march=native")/d' 'source/CMakeLists.txt'
   '';
 
-  preFixup = ''
-    # Remove broken uiohook development files
-    rm -r $out/lib/cmake $out/lib/pkgconfig
-  '';
-
   dontWrapQtApps = true;
 
   meta = {
