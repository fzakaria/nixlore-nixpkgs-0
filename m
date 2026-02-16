From: "peng0in" <peng0in@skyoasis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] stb: Remove changes on non breaking packages
Date: Mon, 16 Feb 2026 21:15:41 +0000
Message-ID: <491159.patch.3bb33b543254@nixpkgs.nixlore.dev>
In-Reply-To: <491159@nixpkgs.nixlore.dev>
References: <491159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491159/commits/3bb33b543254210beb152bc79a341cfddc89dde9
X-GitHub-Login: JulHee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperhdr/package.nix     | 4 ++--
 pkgs/by-name/im/imagelol/package.nix     | 6 +++---
 pkgs/by-name/lm/lms/package.nix          | 4 ++--
 pkgs/by-name/qo/qoi/package.nix          | 4 ++--
 pkgs/by-name/sh/shadps4/package.nix      | 4 ++--
 pkgs/by-name/st/stb_2023/package.nix     | 2 +-
 pkgs/by-name/su/supercell-wx/package.nix | 6 +++---
 pkgs/by-name/ti/timg/package.nix         | 4 ++--
 pkgs/by-name/ti/tinygltf/package.nix     | 4 ++--
 9 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
index 65c0bdb716f4..cdd183d90168 100644
--- a/pkgs/by-name/hy/hyperhdr/package.nix
+++ b/pkgs/by-name/hy/hyperhdr/package.nix
@@ -18,7 +18,7 @@
   lunasvg,
   nanopb,
   linalg,
-  stb_2023,
+  stb,
 }:
 
 let
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qtbase
     qt6Packages.qtserialport
     sdbus-cpp_2
-    stb_2023
+    stb
     xz
   ];
 
diff --git a/pkgs/by-name/im/imagelol/package.nix b/pkgs/by-name/im/imagelol/package.nix
index 2e19e078c236..1a4e394293d5 100644
--- a/pkgs/by-name/im/imagelol/package.nix
+++ b/pkgs/by-name/im/imagelol/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   cmake,
   libpng,
-  stb_2023,
+  stb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # use system stb headers
     substituteInPlace External/stb_image-cmake/CMakeLists.txt \
-      --replace-fail '"''${CMAKE_CURRENT_SOURCE_DIR}/../stb"' '"${stb_2023}/include/stb"'
+      --replace-fail '"''${CMAKE_CURRENT_SOURCE_DIR}/../stb"' '"${stb}/include/stb"'
 
     # remove bundled libraries
     rm -r External/zlib External/zlib-no-examples External/libpng External/stb
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libpng
-    stb_2023
+    stb
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
index 7587e8283a68..6320250049e2 100644
--- a/pkgs/by-name/lm/lms/package.nix
+++ b/pkgs/by-name/lm/lms/package.nix
@@ -15,7 +15,7 @@
   zlib,
   libsm,
   libice,
-  stb_2023,
+  stb,
   openssl,
   xxHash,
   pugixml,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     libsm
     libice
-    stb_2023
+    stb
     openssl
     xxHash
     pugixml
diff --git a/pkgs/by-name/qo/qoi/package.nix b/pkgs/by-name/qo/qoi/package.nix
index 1ab93de308b5..2bbce98bac03 100644
--- a/pkgs/by-name/qo/qoi/package.nix
+++ b/pkgs/by-name/qo/qoi/package.nix
@@ -3,7 +3,7 @@
   lib,
   libpng,
   nix-update-script,
-  stb_2023,
+  stb,
   stdenv,
   testers,
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildOutputs = [ ];
 
   makeFlags = [
-    "CFLAGS=-I${lib.getDev stb_2023}/include/stb"
+    "CFLAGS=-I${lib.getDev stb}/include/stb"
     "PREFIX=${placeholder "dev"}"
     "BINDIR=${placeholder "out"}/bin"
   ];
diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 0d9da73cba13..87b323bf5a9a 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -41,7 +41,7 @@
   renderdoc,
   robin-map,
   sndio,
-  stb_2023,
+  stb,
   toml11,
   util-linux,
   vulkan-headers,
@@ -120,7 +120,7 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
     renderdoc
     robin-map
     sndio
-    stb_2023
+    stb
     toml11
     util-linux
     vulkan-headers
diff --git a/pkgs/by-name/st/stb_2023/package.nix b/pkgs/by-name/st/stb_2023/package.nix
index 4837ae46a9ac..3283dcc11f17 100644
--- a/pkgs/by-name/st/stb_2023/package.nix
+++ b/pkgs/by-name/st/stb_2023/package.nix
@@ -7,7 +7,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "stb_2023";
+  pname = "stb";
   version = "0-unstable-2023-01-29";
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
index 3b2c92671ea4..9631281f6046 100644
--- a/pkgs/by-name/su/supercell-wx/package.nix
+++ b/pkgs/by-name/su/supercell-wx/package.nix
@@ -30,7 +30,7 @@
   range-v3,
   re2,
   spdlog,
-  stb_2023,
+  stb,
   zlib,
 }:
 let
@@ -111,7 +111,7 @@ buildStdenv.mkDerivation (finalAttrs: {
 
     # These tests aren't built by 'all', but ctest still tries to run them.
     (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "-E;'test_mln_core|test_mln_widgets'")
-    (lib.cmakeFeature "STB_INCLUDE_DIR" "${stb_2023}/include/stb")
+    (lib.cmakeFeature "STB_INCLUDE_DIR" "${stb}/include/stb")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TRACY" "${tracy.src}")
   ];
 
@@ -151,7 +151,7 @@ buildStdenv.mkDerivation (finalAttrs: {
     re2
     range-v3
     spdlog
-    stb_2023
+    stb
     zlib
   ];
 
diff --git a/pkgs/by-name/ti/timg/package.nix b/pkgs/by-name/ti/timg/package.nix
index 3e73a2680fa7..ffe8b6cdb6b4 100644
--- a/pkgs/by-name/ti/timg/package.nix
+++ b/pkgs/by-name/ti/timg/package.nix
@@ -13,7 +13,7 @@
   librsvg,
   cairo,
   pkg-config,
-  stb_2023,
+  stb,
   qoi,
   stdenv,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     librsvg
     cairo
     qoi.dev
-    stb_2023
+    stb
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ti/tinygltf/package.nix b/pkgs/by-name/ti/tinygltf/package.nix
index 715a0e95d831..6ea3a0ba875e 100644
--- a/pkgs/by-name/ti/tinygltf/package.nix
+++ b/pkgs/by-name/ti/tinygltf/package.nix
@@ -10,7 +10,7 @@
 
   # propagatedBuildInputs
   nlohmann_json,
-  stb_2023,
+  stb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [
     nlohmann_json
-    stb_2023
+    stb
   ];
 
   cmakeFlags = [
