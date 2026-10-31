From: "Aiden Schembri" <aiden.schembri.23@um.edu.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] ladybird: 0-unstable-2026-10-06 -> 0-unstable-2026-10-14
Date: Sat, 31 Oct 2026 14:36:47 +0000
Message-ID: <581424.patch.ad406fad69b3@nixpkgs.nixlore.dev>
In-Reply-To: <581424@nixpkgs.nixlore.dev>
References: <581424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581424/commits/ad406fad69b3cd77a6479e33c7f17932cf0e65a0
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e42e09483fdc1e213a994dea8c940b5b817392bb)
---
 pkgs/by-name/la/ladybird/darwin-build.patch   |  6 ++---
 pkgs/by-name/la/ladybird/package.nix          | 25 +++++++++++++------
 .../la/ladybird/webgl-generation-order.patch  |  4 +--
 3 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/darwin-build.patch b/pkgs/by-name/la/ladybird/darwin-build.patch
index 04fec3d81fe4..de0512b8ec8a 100644
--- a/pkgs/by-name/la/ladybird/darwin-build.patch
+++ b/pkgs/by-name/la/ladybird/darwin-build.patch
@@ -8,13 +8,11 @@ when no certificate file was supplied explicitly.
 
 --- a/Libraries/LibGfx/CMakeLists.txt
 +++ b/Libraries/LibGfx/CMakeLists.txt
-@@ -99,6 +99,7 @@
- endif()
+@@ -105,4 +105,5 @@
 
  if (APPLE)
 +    target_link_libraries(LibGfx PRIVATE "-framework CoreText")
-     target_link_libraries(LibCore PUBLIC "-framework Metal")
-     target_link_libraries(LibCore PUBLIC "-framework Accelerate")
+     target_link_libraries(LibGfx PRIVATE "-framework Metal" "-framework Accelerate")
  endif()
 --- a/Meta/CMake/compile_options.cmake
 +++ b/Meta/CMake/compile_options.cmake
diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 8826f7be3fd2..294d559d8df7 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -14,6 +14,7 @@
   pkg-config,
   curlFull, # Websocket support
   libavif,
+  libicns,
   angle, # libEGL
   brotli,
   cpptrace,
@@ -77,18 +78,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2026-10-06";
+  version = "0-unstable-2026-10-14";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "37073e789a856bcb542427cd69f3442bb22adcc8";
-    hash = "sha256-oufMcoJn09IWlDWbyjyOXw6oIKcotNkMbSyzRzTx4k8=";
+    rev = "41e923c58147fd7ff64dcbc1ea52456ddf235c3c";
+    hash = "sha256-LQAe+TkqdpWU0ipq3pkuEwx0fhl0RlTPG+xxEBAjTMY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-EvFltK5xHWcAP67iuosI4YqngiMrX+kaocl3wutM2GU=";
+    hash = "sha256-r4HKvfwDqcH3nuS72+PmgP9xmlG5yPvmxtGrwbTodSU=";
   };
 
   patches = [
@@ -160,6 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ glslang ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     makeWrapper
+    libicns
     rcodesign
   ];
 
@@ -202,6 +204,15 @@ stdenv.mkDerivation (finalAttrs: {
       gnFlags = prev.gnFlags ++ [
         "extra_cflags+=[\"-DSKCMS_DLL\"]"
       ];
+      postInstall =
+        (prev.postInstall or "")
+        + lib.optionalString stdenv.hostPlatform.isDarwin ''
+          # Ladybird's native font loader uses SkTypeface_Mac::MakeFromStream.
+          install -Dm644 ../../src/ports/SkTypeface_mac_ct.h \
+            $out/include/skia/src/ports/SkTypeface_mac_ct.h
+          install -Dm644 ../../src/utils/mac/SkUniqueCFRef.h \
+            $out/include/skia/src/utils/mac/SkUniqueCFRef.h
+        '';
     }))
     (wuffs.overrideAttrs (prev: {
       # Ladybird includes the stable 0.3 single-file library.
@@ -252,8 +263,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_LIBEXECDIR=libexec"
   ];
 
-  # FIXME: Add an option to -DENABLE_QT=ON on macOS to use Qt rather than Cocoa for the GUI
-
   # ld: [...]/OESVertexArrayObject.cpp.o: undefined reference to symbol 'glIsVertexArrayOES'
   # ld: [...]/libGL.so.1: error adding symbols: DSO missing from command line
   # https://github.com/LadybirdBrowser/ladybird/issues/371#issuecomment-2616415434
@@ -262,6 +271,8 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/Applications $out/bin
     mv $out/bundle/Ladybird.app $out/Applications
+    png2icns "$out/Applications/Ladybird.app/Contents/Resources/app_icon.icns" \
+      ${finalAttrs.src}/UI/Icons/macos/app_icon.iconset/icon_{16x16,32x32,128x128,256x256,512x512,512x512@2x}.png
     makeWrapper "$out/Applications/Ladybird.app/Contents/MacOS/Ladybird" "$out/bin/Ladybird"
   '';
 
@@ -301,7 +312,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   meta = {
-    description = "Browser using the SerenityOS LibWeb engine with a Qt or Cocoa GUI";
+    description = "Browser using the SerenityOS LibWeb engine with a Qt GUI";
     homepage = "https://ladybird.org";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/la/ladybird/webgl-generation-order.patch b/pkgs/by-name/la/ladybird/webgl-generation-order.patch
index d23ecac413b3..d20950e1830b 100644
--- a/pkgs/by-name/la/ladybird/webgl-generation-order.patch
+++ b/pkgs/by-name/la/ladybird/webgl-generation-order.patch
@@ -4,11 +4,11 @@ before the GLFunctions generator runs.
 
 --- a/Libraries/LibCompositing/CMakeLists.txt
 +++ b/Libraries/LibCompositing/CMakeLists.txt
-@@ -67,6 +67,7 @@
+@@ -60,6 +60,7 @@
  test_rust_crate(MANIFEST_PATH Rust/Cargo.toml CRATE_NAME libcompositing_rust)
 
  ladybird_lib(LibCompositing compositing EXPLICIT_SYMBOL_EXPORT)
 +add_dependencies(LibCompositing generate_GLFunctions.cpp)
  target_link_libraries(LibCompositing PUBLIC LibWebCommon)
- target_link_libraries(LibCompositing PRIVATE LibCore LibGfx LibIPC LibMedia LibThreading skia libcompositing_rust)
+ target_link_libraries(LibCompositing PRIVATE LibCore LibGfx LibIPC LibMedia LibThreading libcompositing_rust)
 
