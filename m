From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ladybird: 0-unstable-2026-10-14 -> 0-unstable-2026-10-24
Date: Sat, 24 Oct 2026 17:48:09 +0000
Message-ID: <578408.patch.25384c106225@nixpkgs.nixlore.dev>
In-Reply-To: <578408@nixpkgs.nixlore.dev>
References: <578408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578408/commits/25384c1062254e4ddfbf511fb001ac57e76b600e
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/darwin-build.patch | 24 +----------
 pkgs/by-name/la/ladybird/package.nix        | 45 ++++-----------------
 2 files changed, 10 insertions(+), 59 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/darwin-build.patch b/pkgs/by-name/la/ladybird/darwin-build.patch
index de0512b8ec8a..d58a424e6560 100644
--- a/pkgs/by-name/la/ladybird/darwin-build.patch
+++ b/pkgs/by-name/la/ladybird/darwin-build.patch
@@ -1,19 +1,10 @@
-Link LibGfx's direct CoreText calls explicitly and use Nix dependencies
-instead of searching the host's Homebrew installation.
+Use Nix dependencies instead of searching the host's Homebrew installation.
 
 Defer bundle signing until postFixup, after Nix has finished modifying it.
-Use rcodesign for helper and Cranelift compiler signing during the build.
+Use rcodesign for helper signing during the build.
 Provide a default CA bundle to both curl and the RequestServer sandbox
 when no certificate file was supplied explicitly.
 
---- a/Libraries/LibGfx/CMakeLists.txt
-+++ b/Libraries/LibGfx/CMakeLists.txt
-@@ -105,4 +105,5 @@
-
- if (APPLE)
-+    target_link_libraries(LibGfx PRIVATE "-framework CoreText")
-     target_link_libraries(LibGfx PRIVATE "-framework Metal" "-framework Accelerate")
- endif()
 --- a/Meta/CMake/compile_options.cmake
 +++ b/Meta/CMake/compile_options.cmake
 @@ -210,7 +210,6 @@
@@ -79,14 +70,3 @@ when no certificate file was supplied explicitly.
          VERBATIM
      )
  endfunction()
---- a/Libraries/LibWasm/CMakeLists.txt
-+++ b/Libraries/LibWasm/CMakeLists.txt
-@@ -50,7 +50,7 @@
-         set(cranelift_compiler_signed_stamp "${CMAKE_CURRENT_BINARY_DIR}/cranelift_compiler_signed.stamp")
-         add_custom_command(
-             OUTPUT "${cranelift_compiler_signed_stamp}"
--            COMMAND codesign -s - -f -o runtime "${WASM_CRANELIFT_COMPILER_BINARY}"
-+            COMMAND rcodesign sign --code-signature-flags runtime "${WASM_CRANELIFT_COMPILER_BINARY}"
-             COMMAND "${CMAKE_COMMAND}" -E touch "${cranelift_compiler_signed_stamp}"
-             DEPENDS "${WASM_CRANELIFT_COMPILER_BINARY}"
-             VERBATIM
diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index b403aadaeb3b..8fe4cb0966b2 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -5,7 +5,6 @@
   darwinMinVersionHook,
   cacert,
   fetchFromGitHub,
-  fetchzip,
   pdfjs,
   chromium-hsts-preload-list,
   cmake,
@@ -61,35 +60,23 @@
   vulkan-loader,
   vulkan-memory-allocator,
   zlib,
+  zmij,
 }:
 
-let
-  # The integration patch shipped by Ladybird targets this PDF.js version.
-  pdfjsForLadybird = pdfjs.overrideAttrs (
-    final: _prev: {
-      version = "5.6.205";
-      src = fetchzip {
-        url = "https://github.com/mozilla/pdf.js/releases/download/v${final.version}/pdfjs-${final.version}-dist.zip";
-        hash = "sha256-JMmxoT68PNJ/MmlMwVNYcHerorklLv5YY6C55xjn73w=";
-        stripRoot = false;
-      };
-    }
-  );
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2026-10-14";
+  version = "0-unstable-2026-10-24";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "41e923c58147fd7ff64dcbc1ea52456ddf235c3c";
-    hash = "sha256-LQAe+TkqdpWU0ipq3pkuEwx0fhl0RlTPG+xxEBAjTMY=";
+    rev = "7e15f8e935189b116dd178537849f2e1c94ed764";
+    hash = "sha256-xsvPE6mpbHreBvIfbmpONQywlUkE6uF6dZKzHU8M/eE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-r4HKvfwDqcH3nuS72+PmgP9xmlG5yPvmxtGrwbTodSU=";
+    hash = "sha256-pPS3GJsDcvzZAEQina1v6SGPLmhtetXUX5+paTRY428=";
   };
 
   patches = [
@@ -107,7 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     sed -i '/iconutil/d' UI/CMakeLists.txt
 
-
     # https://github.com/LadybirdBrowser/ladybird/pull/12751
     # New Rust releases can deprecate APIs used by this snapshot.
     substituteInPlace Meta/CMake/rust_crate.cmake \
@@ -117,7 +103,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Use nixpkgs' FFmpeg, which already provides the additional decoders.
     substituteInPlace Meta/CMake/check_for_dependencies.cmake \
       --replace-fail libavcodec-ladybird libavcodec \
-      --replace-fail libavformat-ladybird libavformat \
       --replace-fail libavutil-ladybird libavutil \
       --replace-fail libswresample-ladybird libswresample
 
@@ -126,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
       Meta/CMake/check_for_dependencies.cmake
 
     # Install the same PDF viewer assets and integration patch as the vcpkg build.
-    cp -r ${pdfjsForLadybird}/share/pdf.js pdfjs
+    cp -r ${pdfjs}/share/pdf.js pdfjs
     chmod -R u+w pdfjs
     patch -d pdfjs -p1 < Meta/CMake/vcpkg/overlay-ports/pdfjs/0001-ladybird-embed.patch
     substituteInPlace UI/cmake/ResourceFiles.cmake \
@@ -220,27 +205,13 @@ stdenv.mkDerivation (finalAttrs: {
             $out/include/skia/src/utils/mac/SkUniqueCFRef.h
         '';
     }))
-    (wuffs.overrideAttrs (prev: {
-      # Ladybird includes the stable 0.3 single-file library.
-      version = "0.3.4";
-      vendorHash = "sha256-CRzsGHE3K/WWPX0A3B1CvvEdADlxdIhaT5fOtaA3LPo=";
-      src = fetchFromGitHub {
-        owner = "google";
-        repo = "wuffs";
-        tag = "v0.3.4";
-        hash = "sha256-XiaHus+bZ4jAk2zwinzz7VzyThCNlx36Auqyw2OH5rM=";
-      };
-      postInstall =
-        lib.replaceStrings
-          [ "release/c/wuffs-unsupported-snapshot.c" "wuffs-v0.4.c" ]
-          [ "release/c/wuffs-v0.3.c" "wuffs-v0.3.c" ]
-          prev.postInstall;
-    }))
+    wuffs
     woff2
     icu78
     simdjson
     sqlite
     zlib
+    zmij
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libpulseaudio.dev
