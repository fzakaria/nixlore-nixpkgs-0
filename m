From: "Harry Maclean" <harry@hmac.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libopenshot: fix build on darwin
Date: Fri, 13 Nov 2026 12:53:25 +0000
Message-ID: <587660.patch.62508b9e197b@nixpkgs.nixlore.dev>
In-Reply-To: <587660@nixpkgs.nixlore.dev>
References: <587660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587660/commits/62508b9e197bdc1617b3883438f1305c1e367cc1
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The tests load libopenshot-audio via its rpath, which doesn't
resolve. Fix by changing the install name of libopenshot-audio to
point to its absolute path in the nix store, using install_name_tool
(darwin only).
2. The tests also load resvg and fail for the same reason, so use
the same fix there.
3. The AudioDeviceManager test assumes the default audio interface
is 44100 Hz, but this isn't always true, so skip that test.
4. tests/FFmpegReader.cpp redefines private as public in order to
access some private declarations in FFmpegReader.h. However this
recursively affects all imports in FFmpegReader.h, which can cause
the compiler to fail on declarations with conflicting visibility.
Work around this by importing the conflicting header first,
so it isn't re-imported while private is redefined.
---
 pkgs/by-name/li/libopenshot-audio/package.nix | 5 +++++
 pkgs/by-name/li/libopenshot/package.nix       | 8 ++++++--
 pkgs/by-name/re/resvg/package.nix             | 5 +++++
 3 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libopenshot-audio/package.nix b/pkgs/by-name/li/libopenshot-audio/package.nix
index 61a5dcb57477..64c19d79fa96 100644
--- a/pkgs/by-name/li/libopenshot-audio/package.nix
+++ b/pkgs/by-name/li/libopenshot-audio/package.nix
@@ -57,6 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install_name_tool -id $out/lib/libopenshot-audio.10.dylib $out/lib/libopenshot-audio.${finalAttrs.version}.dylib
+    install_name_tool -change @rpath/libopenshot-audio.10.dylib $out/lib/libopenshot-audio.10.dylib $out/bin/openshot-audio-demo
+  '';
+
   meta = {
     homepage = "http://openshot.org/";
     description = "High-quality sound editing library";
diff --git a/pkgs/by-name/li/libopenshot/package.nix b/pkgs/by-name/li/libopenshot/package.nix
index 681ac667ee60..0d52b6747b01 100644
--- a/pkgs/by-name/li/libopenshot/package.nix
+++ b/pkgs/by-name/li/libopenshot/package.nix
@@ -42,6 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace CMakeLists.txt \
       --replace-fail "set(CMAKE_CXX_STANDARD 17)" "set(CMAKE_CXX_STANDARD 20)"
     sed -i 's/\blerp(/lerp_(/g' src/effects/{AnalogTape,DenoiseImage,FilmGrain}.cpp
+    # The test's `#define private public` also rewrites `private:` in libc++ and Qt headers,
+    # which breaks libc++ 22's <ranges>. Include Clip.h first so those headers are already processed.
+    sed -i 's/^#define private public$/#include "Clip.h"\n#define private public/' tests/FFmpegReader.cpp
   '';
 
   nativeBuildInputs = [
@@ -85,10 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [ ctestCheckHook ];
 
-  # Spherical metadata is not round-tripped when writing/reading with FFmpeg 8
+  # Spherical metadata is not round-tripped when writing/reading with FFmpeg 8.
+  # AudioDeviceManager expects a 44100 Hz default output device, which depends on the host.
   ctestFlags = [
     "--exclude-regex"
-    "^SphericalMetadata"
+    "^(SphericalMetadata|AudioDeviceManager)"
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/re/resvg/package.nix b/pkgs/by-name/re/resvg/package.nix
index b9c6dae16700..45521e7f7bba 100644
--- a/pkgs/by-name/re/resvg/package.nix
+++ b/pkgs/by-name/re/resvg/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
 }:
@@ -27,6 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 -t $out/include crates/c-api/*.h
   '';
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install_name_tool -id $out/lib/libresvg.dylib $out/lib/libresvg.dylib
+  '';
+
   meta = {
     description = "SVG rendering library";
     homepage = "https://github.com/linebender/resvg";
