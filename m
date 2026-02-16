From: "peng0in" <peng0in@skyoasis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] stb: Rename package to stb_2023
Date: Mon, 16 Feb 2026 21:15:39 +0000
Message-ID: <491159.patch.a12110622c0c@nixpkgs.nixlore.dev>
In-Reply-To: <491159@nixpkgs.nixlore.dev>
References: <491159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491159/commits/a12110622c0c27bc9cc3a11bc82975f078b55c85
X-GitHub-Login: JulHee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update all dependent packages
---
 pkgs/applications/misc/curaengine/default.nix |  4 +-
 pkgs/by-name/ga/gamescope/package.nix         |  4 +-
 pkgs/by-name/hy/hyperhdr/package.nix          |  4 +-
 pkgs/by-name/im/imagelol/package.nix          |  6 +-
 pkgs/by-name/lm/lms/package.nix               |  4 +-
 pkgs/by-name/qo/qoi/package.nix               |  4 +-
 pkgs/by-name/sh/shadps4/package.nix           |  4 +-
 pkgs/by-name/st/stb/package.nix               | 56 -------------------
 pkgs/by-name/st/stb_2023/package.nix          | 56 +++++++++++++++++++
 pkgs/by-name/su/supercell-wx/package.nix      |  6 +-
 pkgs/by-name/ti/timg/package.nix              |  4 +-
 pkgs/by-name/ti/tinygltf/package.nix          |  4 +-
 12 files changed, 78 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/by-name/st/stb/package.nix
 create mode 100644 pkgs/by-name/st/stb_2023/package.nix

diff --git a/pkgs/applications/misc/curaengine/default.nix b/pkgs/applications/misc/curaengine/default.nix
index d68826a63009..411c24b05e95 100644
--- a/pkgs/applications/misc/curaengine/default.nix
+++ b/pkgs/applications/misc/curaengine/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   libarcus,
-  stb,
+  stb_2023,
   protobuf,
   fetchpatch,
 }:
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     libarcus
-    stb
+    stb_2023
     protobuf
   ];
 
diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 8c2e8e005ebd..f9583533d6bb 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -41,7 +41,7 @@
   libinput,
   glslang,
   hwdata,
-  stb,
+  stb_2023,
   wlroots_0_17,
   libdecor,
   lcms,
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "enable_gamescope_wsi_layer" enableWsi)
 
     (lib.mesonOption "glm_include_dir" "${lib.getInclude glm}/include")
-    (lib.mesonOption "stb_include_dir" "${lib.getInclude stb}/include/stb")
+    (lib.mesonOption "stb_include_dir" "${lib.getInclude stb_2023}/include/stb")
   ];
 
   # don't install vendored vkroots etc
diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
index cdd183d90168..65c0bdb716f4 100644
--- a/pkgs/by-name/hy/hyperhdr/package.nix
+++ b/pkgs/by-name/hy/hyperhdr/package.nix
@@ -18,7 +18,7 @@
   lunasvg,
   nanopb,
   linalg,
-  stb,
+  stb_2023,
 }:
 
 let
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qtbase
     qt6Packages.qtserialport
     sdbus-cpp_2
-    stb
+    stb_2023
     xz
   ];
 
diff --git a/pkgs/by-name/im/imagelol/package.nix b/pkgs/by-name/im/imagelol/package.nix
index 1a4e394293d5..2e19e078c236 100644
--- a/pkgs/by-name/im/imagelol/package.nix
+++ b/pkgs/by-name/im/imagelol/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   cmake,
   libpng,
-  stb,
+  stb_2023,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # use system stb headers
     substituteInPlace External/stb_image-cmake/CMakeLists.txt \
-      --replace-fail '"''${CMAKE_CURRENT_SOURCE_DIR}/../stb"' '"${stb}/include/stb"'
+      --replace-fail '"''${CMAKE_CURRENT_SOURCE_DIR}/../stb"' '"${stb_2023}/include/stb"'
 
     # remove bundled libraries
     rm -r External/zlib External/zlib-no-examples External/libpng External/stb
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libpng
-    stb
+    stb_2023
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
index 6320250049e2..7587e8283a68 100644
--- a/pkgs/by-name/lm/lms/package.nix
+++ b/pkgs/by-name/lm/lms/package.nix
@@ -15,7 +15,7 @@
   zlib,
   libsm,
   libice,
-  stb,
+  stb_2023,
   openssl,
   xxHash,
   pugixml,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     libsm
     libice
-    stb
+    stb_2023
     openssl
     xxHash
     pugixml
diff --git a/pkgs/by-name/qo/qoi/package.nix b/pkgs/by-name/qo/qoi/package.nix
index 2bbce98bac03..1ab93de308b5 100644
--- a/pkgs/by-name/qo/qoi/package.nix
+++ b/pkgs/by-name/qo/qoi/package.nix
@@ -3,7 +3,7 @@
   lib,
   libpng,
   nix-update-script,
-  stb,
+  stb_2023,
   stdenv,
   testers,
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildOutputs = [ ];
 
   makeFlags = [
-    "CFLAGS=-I${lib.getDev stb}/include/stb"
+    "CFLAGS=-I${lib.getDev stb_2023}/include/stb"
     "PREFIX=${placeholder "dev"}"
     "BINDIR=${placeholder "out"}/bin"
   ];
diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 87b323bf5a9a..0d9da73cba13 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -41,7 +41,7 @@
   renderdoc,
   robin-map,
   sndio,
-  stb,
+  stb_2023,
   toml11,
   util-linux,
   vulkan-headers,
@@ -120,7 +120,7 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
     renderdoc
     robin-map
     sndio
-    stb
+    stb_2023
     toml11
     util-linux
     vulkan-headers
diff --git a/pkgs/by-name/st/stb/package.nix b/pkgs/by-name/st/stb/package.nix
deleted file mode 100644
index 3283dcc11f17..000000000000
--- a/pkgs/by-name/st/stb/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  copyPkgconfigItems,
-  makePkgconfigItem,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "stb";
-  version = "0-unstable-2023-01-29";
-
-  src = fetchFromGitHub {
-    owner = "nothings";
-    repo = "stb";
-    rev = "5736b15f7ea0ffb08dd38af21067c314d6a3aae9";
-    hash = "sha256-s2ASdlT3bBNrqvwfhhN6skjbmyEnUgvNOrvhgUSRj98=";
-  };
-
-  nativeBuildInputs = [ copyPkgconfigItems ];
-
-  pkgconfigItems = [
-    (makePkgconfigItem rec {
-      name = "stb";
-      version = "1";
-      cflags = [ "-I${variables.includedir}/stb" ];
-      variables = rec {
-        prefix = "${placeholder "out"}";
-        includedir = "${prefix}/include";
-      };
-      inherit (finalAttrs.meta) description;
-    })
-  ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/include/stb
-    cp *.h $out/include/stb/
-    cp *.c $out/include/stb/
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Single-file public domain libraries for C/C++";
-    homepage = "https://github.com/nothings/stb";
-    license = with lib.licenses; [
-      mit
-      # OR
-      unlicense
-    ];
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/by-name/st/stb_2023/package.nix b/pkgs/by-name/st/stb_2023/package.nix
new file mode 100644
index 000000000000..4837ae46a9ac
--- /dev/null
+++ b/pkgs/by-name/st/stb_2023/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  copyPkgconfigItems,
+  makePkgconfigItem,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stb_2023";
+  version = "0-unstable-2023-01-29";
+
+  src = fetchFromGitHub {
+    owner = "nothings";
+    repo = "stb";
+    rev = "5736b15f7ea0ffb08dd38af21067c314d6a3aae9";
+    hash = "sha256-s2ASdlT3bBNrqvwfhhN6skjbmyEnUgvNOrvhgUSRj98=";
+  };
+
+  nativeBuildInputs = [ copyPkgconfigItems ];
+
+  pkgconfigItems = [
+    (makePkgconfigItem rec {
+      name = "stb";
+      version = "1";
+      cflags = [ "-I${variables.includedir}/stb" ];
+      variables = rec {
+        prefix = "${placeholder "out"}";
+        includedir = "${prefix}/include";
+      };
+      inherit (finalAttrs.meta) description;
+    })
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/include/stb
+    cp *.h $out/include/stb/
+    cp *.c $out/include/stb/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Single-file public domain libraries for C/C++";
+    homepage = "https://github.com/nothings/stb";
+    license = with lib.licenses; [
+      mit
+      # OR
+      unlicense
+    ];
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
index 9631281f6046..3b2c92671ea4 100644
--- a/pkgs/by-name/su/supercell-wx/package.nix
+++ b/pkgs/by-name/su/supercell-wx/package.nix
@@ -30,7 +30,7 @@
   range-v3,
   re2,
   spdlog,
-  stb,
+  stb_2023,
   zlib,
 }:
 let
@@ -111,7 +111,7 @@ buildStdenv.mkDerivation (finalAttrs: {
 
     # These tests aren't built by 'all', but ctest still tries to run them.
     (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "-E;'test_mln_core|test_mln_widgets'")
-    (lib.cmakeFeature "STB_INCLUDE_DIR" "${stb}/include/stb")
+    (lib.cmakeFeature "STB_INCLUDE_DIR" "${stb_2023}/include/stb")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TRACY" "${tracy.src}")
   ];
 
@@ -151,7 +151,7 @@ buildStdenv.mkDerivation (finalAttrs: {
     re2
     range-v3
     spdlog
-    stb
+    stb_2023
     zlib
   ];
 
diff --git a/pkgs/by-name/ti/timg/package.nix b/pkgs/by-name/ti/timg/package.nix
index ffe8b6cdb6b4..3e73a2680fa7 100644
--- a/pkgs/by-name/ti/timg/package.nix
+++ b/pkgs/by-name/ti/timg/package.nix
@@ -13,7 +13,7 @@
   librsvg,
   cairo,
   pkg-config,
-  stb,
+  stb_2023,
   qoi,
   stdenv,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     librsvg
     cairo
     qoi.dev
-    stb
+    stb_2023
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ti/tinygltf/package.nix b/pkgs/by-name/ti/tinygltf/package.nix
index 6ea3a0ba875e..715a0e95d831 100644
--- a/pkgs/by-name/ti/tinygltf/package.nix
+++ b/pkgs/by-name/ti/tinygltf/package.nix
@@ -10,7 +10,7 @@
 
   # propagatedBuildInputs
   nlohmann_json,
-  stb,
+  stb_2023,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [
     nlohmann_json
-    stb
+    stb_2023
   ];
 
   cmakeFlags = [
