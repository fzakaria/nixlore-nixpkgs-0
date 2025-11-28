From: "Arturo" <arturocs@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu-primehack: fix build on release 25.11
Date: Fri, 28 Nov 2025 05:19:32 +0000
Message-ID: <465842.patch.68626d5cafc0@nixpkgs.nixlore.dev>
In-Reply-To: <465842@nixpkgs.nixlore.dev>
References: <465842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465842/commits/68626d5cafc06e300808ae96f6b09dc2a0eaee15
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ffdb7349697a2c3169f63cc168f6147185f6bbc2)
---
 .../do/dolphin-emu-primehack/package.nix      | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index 25f704b90df3..0aea13b4ce0d 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-
+  fetchpatch2,
   # nativeBuildInputs
   pkg-config,
   cmake,
@@ -12,7 +12,7 @@
   curl,
   enet,
   ffmpeg,
-  fmt,
+  fmt_9,
   gettext,
   libGL,
   libGLU,
@@ -26,12 +26,13 @@
   libpthreadstubs,
   libpulseaudio,
   libusb1,
-  mbedtls_2,
+  mbedtls,
   miniupnpc,
   openal,
   pcre,
   portaudio,
   readline,
+  SDL2,
   sfml,
   soundtouch,
   xz,
@@ -62,6 +63,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/9AabEJ2ZOvHeSGXWRuOucmjleBMRcJfhX+VDeldbgo=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/dolphin-emu/dolphin/commit/8edef722ce1aae65d5a39faf58753044de48b6e0.patch?full_index=1";
+      hash = "sha256-QEG0p+AzrExWrOxL0qRPa+60GlL0DlLyVBrbG6pGuog=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
@@ -74,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     enet
     ffmpeg
-    fmt
+    fmt_9
     gettext
     libGL
     libGLU
@@ -88,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpthreadstubs
     libpulseaudio
     libusb1
-    mbedtls_2
+    mbedtls
     miniupnpc
     openal
     pcre
@@ -96,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
     qt6.qtsvg
     readline
+    SDL2
     sfml
     soundtouch
     xz
@@ -115,6 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "USE_SHARED_ENET" true)
     (lib.cmakeBool "ENABLE_LTO" true)
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.cmakeBool "OSX_USE_DEFAULT_SEARCH_PATH" true)
