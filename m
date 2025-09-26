From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fltk14: add wayland support
Date: Fri, 26 Sep 2025 12:05:20 +0000
Message-ID: <446331.patch.252bb01d91fb@nixpkgs.nixlore.dev>
In-Reply-To: <446331@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331/commits/252bb01d91fbbc534aa6d7f382071746f16090ce
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fltk/1.4.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
index 8315d580a191..a1662eeb665c 100644
--- a/pkgs/development/libraries/fltk/1.4.nix
+++ b/pkgs/development/libraries/fltk/1.4.nix
@@ -34,12 +34,21 @@
 
   withXorg ? stdenv.hostPlatform.isLinux,
 
+  withWayland ? stdenv.hostPlatform.isLinux && withCairo,
+  wayland,
+  wayland-protocols,
+  libxkbcommon,
+  wayland-scanner,
+
   withExamples ? (stdenv.buildPlatform == stdenv.hostPlatform),
 }:
 
 # pango support depends on Xft
 assert withPango -> withXorg;
 
+# wayland support depends on cairo
+assert withWayland -> withCairo;
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "fltk";
   version = "1.4.4";
@@ -64,6 +73,9 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
   ]
+  ++ lib.optionals withWayland [
+    wayland-scanner
+  ]
   ++ lib.optionals withDocs [
     doxygen
     graphviz
@@ -98,6 +110,11 @@ stdenv.mkDerivation (finalAttrs: {
     libXft
     libXrender
   ]
+  ++ lib.optionals withWayland [
+    wayland
+    wayland-protocols
+    libxkbcommon
+  ]
   ++ lib.optionals withCairo [
     cairo
   ]
@@ -120,6 +137,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "FLTK_USE_XFT" withXorg)
     (lib.cmakeBool "FLTK_USE_XRENDER" withXorg)
 
+    # Wayland
+    (lib.cmakeBool "FLTK_BACKEND_WAYLAND" withWayland)
+
     # GL
     (lib.cmakeBool "FLTK_BUILD_GL" withGL)
 
