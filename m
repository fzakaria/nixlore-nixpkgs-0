From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gzdoom, uzdoom, zmusic: link audio libraries directly
Date: Sun, 06 Sep 2026 15:17:38 +0000
Message-ID: <560575.patch.5137704e3b14@nixpkgs.nixlore.dev>
In-Reply-To: <560575@nixpkgs.nixlore.dev>
References: <560575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560575/commits/5137704e3b14cde101bb47dc05cc122dca7fb8e4
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gzdoom/package.nix |  2 ++
 pkgs/by-name/uz/uzdoom/package.nix | 12 +++++-------
 pkgs/by-name/zm/zmusic/package.nix |  5 +++++
 3 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gz/gzdoom/package.nix b/pkgs/by-name/gz/gzdoom/package.nix
index 518279b85cff..344fd48931ba 100644
--- a/pkgs/by-name/gz/gzdoom/package.nix
+++ b/pkgs/by-name/gz/gzdoom/package.nix
@@ -81,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.cmakeBool "HAVE_GLES2" false)
+    (lib.cmakeFeature "OPENAL_INCLUDE_DIR" "${openal}/include/AL")
+    (lib.cmakeFeature "OPENAL_LIBRARY" "${openal}/lib/libopenal.dylib")
   ];
 
   desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
index aef97beef463..203d3732ad70 100644
--- a/pkgs/by-name/uz/uzdoom/package.nix
+++ b/pkgs/by-name/uz/uzdoom/package.nix
@@ -57,8 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     glib
     libGL
+    libsndfile
     libvpx
     libwebp
+    mpg123
     openal
     sdl2-compat
     vulkan-loader
@@ -74,7 +76,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    (lib.cmakeBool "DYN_MPG123" false)
     (lib.cmakeBool "DYN_OPENAL" false)
+    (lib.cmakeBool "DYN_SNDFILE" false)
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.cmakeFeature "OPENAL_INCLUDE_DIR" "${openal}/include/AL")
@@ -100,13 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     mv $out/bin/uzdoom $out/share/games/uzdoom/uzdoom
     makeWrapper $out/share/games/uzdoom/uzdoom $out/bin/uzdoom \
-      --set LD_LIBRARY_PATH ${
-        lib.makeLibraryPath [
-          libsndfile
-          mpg123
-          vulkan-loader
-        ]
-      }
+      --set LD_LIBRARY_PATH ${lib.makeLibraryPath [ vulkan-loader ]}
   '';
 
   meta = {
diff --git a/pkgs/by-name/zm/zmusic/package.nix b/pkgs/by-name/zm/zmusic/package.nix
index b4f22115853f..7c5a687de5c6 100644
--- a/pkgs/by-name/zm/zmusic/package.nix
+++ b/pkgs/by-name/zm/zmusic/package.nix
@@ -51,6 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "DYN_MPG123" false)
+    (lib.cmakeBool "DYN_SNDFILE" false)
+  ];
+
   meta = {
     description = "GZDoom's music system as a standalone library";
     homepage = "https://github.com/ZDoom/ZMusic";
