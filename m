From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] warzone2100: switch source to fetchFromGitHub
Date: Mon, 25 May 2026 02:35:16 +0000
Message-ID: <523847.patch.42416714bf62@nixpkgs.nixlore.dev>
In-Reply-To: <523847@nixpkgs.nixlore.dev>
References: <523847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523847/commits/42416714bf624cd37e45a927682da82cab18aeb9
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/wa/warzone2100/package.nix       | 70 +++++++++++++------
 .../wa/warzone2100/protobuf-cxx20.patch       |  9 +++
 2 files changed, 57 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/by-name/wa/warzone2100/protobuf-cxx20.patch

diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
index 79c6fbeffa95..5e42e12ee4ae 100644
--- a/pkgs/by-name/wa/warzone2100/package.nix
+++ b/pkgs/by-name/wa/warzone2100/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchFromGitHub,
   fetchurl,
   cmake,
   ninja,
@@ -23,7 +24,6 @@
   freetype,
   harfbuzz,
   sqlite,
-  which,
   vulkan-headers,
   vulkan-loader,
   shaderc,
@@ -40,8 +40,6 @@
 }:
 
 let
-  pname = "warzone2100";
-
   sequences = fetchurl {
     url = "mirror://sourceforge/warzone2100/warzone2100/Videos/high-quality-en/sequences.wz";
     hash = "sha256-kP9VLKSnDiU34CfiLFCY6k7RvBG7f8lBOMbJQac9Kfo=";
@@ -49,14 +47,20 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  inherit pname;
+  pname = "warzone2100";
   version = "4.7.0";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/project/warzone2100/releases/${finalAttrs.version}/warzone2100_src.tar.xz";
-    hash = "sha256-le5NW4hoDqGxzyMLZ+qEAo4IokWLhGBayff7nrl8Tjc=";
+  src = fetchFromGitHub {
+    owner = "Warzone2100";
+    repo = "warzone2100";
+    rev = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-GZiBs+aUeRCFixSWJscG47W7Ypgz3mLPHtkNKr4nnvs=";
   };
 
+  # Nixpkgs' protobuf/Abseil headers require C++20; Warzone sets C++17 globally.
+  patches = [ ./protobuf-cxx20.patch ];
+
   buildInputs = [
     sdl3
     libtheora
@@ -74,8 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     protobuf
     libzip
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     vulkan-headers
     vulkan-loader
   ];
@@ -90,14 +92,41 @@ stdenv.mkDerivation (finalAttrs: {
     shaderc
   ];
 
-  postPatch = ''
-    substituteInPlace lib/exceptionhandler/dumpinfo.cpp \
-                      --replace '"which "' '"${which}/bin/which "'
-    substituteInPlace lib/exceptionhandler/exceptionhandler.cpp \
-                      --replace "which %s" "${which}/bin/which %s"
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "CONFIGURE_WZ_COMPILER_WARNINGS()" ""
-  '';
+  postPatch =
+    let
+      cacheContent = lib.generators.toKeyValue { } {
+        VCS_TYPE = "git";
+        VCS_BASENAME = "warzone2100";
+        VCS_TAG = finalAttrs.version;
+        VCS_TAG_TAG_COUNT = 1;
+        VCS_FULL_HASH = "0000000000000000000000000000000000000000";
+        VCS_SHORT_HASH = "0000000";
+        VCS_WC_MODIFIED = 0;
+        VCS_REPO_IS_SHALLOW = 0;
+        VCS_COMMIT_COUNT = 0;
+        VCS_MOST_RECENT_TAGGED_VERSION = finalAttrs.version;
+        VCS_MOST_RECENT_TAGGED_VERSION_TAG_COUNT = 0;
+        VCS_COMMIT_COUNT_SINCE_MOST_RECENT_TAGGED_VERSION = 0;
+        VCS_COMMIT_COUNT_ON_MASTER_UNTIL_BRANCH = 0;
+        VCS_BRANCH_COMMIT_COUNT = 0;
+        VCS_MOST_RECENT_COMMIT_DATE = "2024-01-01";
+        VCS_MOST_RECENT_COMMIT_YEAR = "2024";
+      };
+    in
+    ''
+      printf '%s' '${cacheContent}' > build_tools/autorevision.cache
+
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "CONFIGURE_WZ_COMPILER_WARNINGS()" ""
+
+      DOLLAR='$'
+      substituteInPlace 3rdparty/basis_universal_host_build/CMakeLists.txt \
+        --replace-fail "''${DOLLAR}{CMAKE_COMMAND} chdir" "''${DOLLAR}{CMAKE_COMMAND} -E chdir"
+
+      # Vulkan-Hpp renamed this generated enum from the C macro spelling.
+      substituteInPlace lib/ivis_opengl/gfx_api_vk.cpp \
+        --replace-fail 'vk::ColorSpaceKHR::eVkColorspaceSrgbNonlinear' 'vk::ColorSpaceKHR::eSrgbNonlinear'
+    '';
 
   cmakeFlags = [
     "-DWZ_DISTRIBUTOR=NixOS"
@@ -111,8 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
     #
     # Alternatively, we could have set CMAKE_INSTALL_BINDIR to "bin".
     "-DCMAKE_INSTALL_DATAROOTDIR=${placeholder "out"}/share"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin "-P../configure_mac.cmake";
+  ];
 
   postInstall = lib.optionalString withVideos ''
     ln -sn ${sequences} $out/share/warzone2100/sequences.wz
@@ -132,6 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    changelog = "https://github.com/Warzone2100/warzone2100/blob/${finalAttrs.version}/ChangeLog";
     description = "Free RTS game, originally developed by Pumpkin Studios";
     mainProgram = "warzone2100";
     longDescription = ''
@@ -151,8 +180,5 @@ stdenv.mkDerivation (finalAttrs: {
       fgaz
     ];
     platforms = lib.platforms.all;
-    # configure_mac.cmake tries to download stuff
-    # https://github.com/Warzone2100/warzone2100/blob/master/macosx/README.md
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
diff --git a/pkgs/by-name/wa/warzone2100/protobuf-cxx20.patch b/pkgs/by-name/wa/warzone2100/protobuf-cxx20.patch
new file mode 100644
index 000000000000..e4c2ab4f5d03
--- /dev/null
+++ b/pkgs/by-name/wa/warzone2100/protobuf-cxx20.patch
@@ -0,0 +1,9 @@
+diff --git a/3rdparty/GameNetworkingSockets/src/CMakeLists.txt b/3rdparty/GameNetworkingSockets/src/CMakeLists.txt
+--- a/3rdparty/GameNetworkingSockets/src/CMakeLists.txt
++++ b/3rdparty/GameNetworkingSockets/src/CMakeLists.txt
+@@ -212,1 +212,2 @@
+ macro(set_clientlib_target_properties GNS_TARGET)
++	target_compile_features(${GNS_TARGET} PRIVATE cxx_std_20)
+@@ -380,1 +381,2 @@
++target_compile_features(steamnetworkingsockets_certtool PRIVATE cxx_std_20)
+ endif()
