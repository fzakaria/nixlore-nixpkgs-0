From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surge-xt: rename from surge-XT
Date: Thu, 12 Feb 2026 04:17:42 +0000
Message-ID: <489651.patch.8527659efefa@nixpkgs.nixlore.dev>
In-Reply-To: <489651@nixpkgs.nixlore.dev>
References: <489651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489651/commits/8527659efefa12765ba022ca7e00a0112b189b7d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/su/surge-XT/clap-option.diff |  21 -----
 pkgs/by-name/su/surge-XT/package.nix      | 105 ----------------------
 pkgs/by-name/su/surge-xt/clap-option.diff |  21 +++++
 pkgs/by-name/su/surge-xt/package.nix      | 105 ++++++++++++++++++++++
 pkgs/top-level/aliases.nix                |   1 +
 5 files changed, 127 insertions(+), 126 deletions(-)
 delete mode 100644 pkgs/by-name/su/surge-XT/clap-option.diff
 delete mode 100644 pkgs/by-name/su/surge-XT/package.nix
 create mode 100644 pkgs/by-name/su/surge-xt/clap-option.diff
 create mode 100644 pkgs/by-name/su/surge-xt/package.nix

diff --git a/pkgs/by-name/su/surge-XT/clap-option.diff b/pkgs/by-name/su/surge-XT/clap-option.diff
deleted file mode 100644
index e01502c4d9f8..000000000000
--- a/pkgs/by-name/su/surge-XT/clap-option.diff
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index 31bee8d5..834ee6f6 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -12,6 +12,8 @@ if (NOT SURGE_COMPILE_BLOCK_SIZE)
-   set(SURGE_COMPILE_BLOCK_SIZE 32)
- endif()
- 
-+option(SURGE_BUILD_CLAP "Build Surge as a CLAP" ON)
-+
- set(SURGE_JUCE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/../libs/JUCE" CACHE STRING "Path to JUCE library source tree")
- 
- list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
-@@ -29,7 +31,6 @@ if(${CMAKE_VERSION} VERSION_LESS 3.21)
-   set(SURGE_BUILD_CLAP FALSE)
- else()
-   message(STATUS "CMake version ${CMAKE_VERSION} allows CLAP build")
--  set(SURGE_BUILD_CLAP TRUE)
- endif()
- 
- if(SURGE_BUILD_CLAP)
diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
deleted file mode 100644
index 0b4ce473dbc9..000000000000
--- a/pkgs/by-name/su/surge-XT/package.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  gitUpdater,
-  cmake,
-  pkg-config,
-  alsa-lib,
-  freetype,
-  libjack2,
-  lv2,
-  libx11,
-  libxcursor,
-  libxext,
-  libxinerama,
-  libxrandr,
-
-  buildVST3 ? true,
-  buildLV2 ? true,
-  buildCLAP ? true,
-  buildStandalone ? true,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "surge-XT";
-  version = "1.3.4";
-
-  src = fetchFromGitHub {
-    owner = "surge-synthesizer";
-    repo = "surge";
-    tag = "${finalAttrs.finalPackage.passthru.rev-prefix}${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-4b0H3ZioiXFc4KCeQReobwQZJBl6Ep2/8JlRIwvq/hQ=";
-  };
-
-  patches = [
-    # NOTE: merged in upstream, remove on package update
-    #     (https://github.com/surge-synthesizer/surge/pull/8202)
-    ./clap-option.diff
-  ];
-
-  postPatch = ''
-    # see https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991747333
-    export XDG_DOCUMENTS_DIR=$(mktemp -d)
-
-    # Required for CMake 4
-    # NOTE: libsamplerate is no longer used in Surge-XT, remove on package update
-    substituteInPlace libs/libsamplerate/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 3.1..3.18)' \
-      'cmake_minimum_required(VERSION 4.0)'
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    alsa-lib
-    freetype
-    libjack2
-    libx11
-    libxcursor
-    libxext
-    libxinerama
-    libxrandr
-  ]
-  ++ lib.optionals buildLV2 [ lv2 ];
-
-  enableParallelBuilding = true;
-
-  cmakeFlags = [
-    (lib.cmakeBool "SURGE_SKIP_STANDALONE" (!buildStandalone))
-    (lib.cmakeBool "SURGE_SKIP_VST3" (!buildVST3))
-    (lib.cmakeBool "SURGE_BUILD_LV2" buildLV2)
-    (lib.cmakeBool "SURGE_BUILD_CLAP" buildCLAP)
-  ];
-
-  # JUCE dlopen's these at runtime, crashes without them
-  env.NIX_LDFLAGS = toString [
-    "-lX11"
-    "-lXext"
-    "-lXcursor"
-    "-lXinerama"
-    "-lXrandr"
-  ];
-
-  passthru = {
-    rev-prefix = "release_xt_";
-    updateScript = gitUpdater {
-      inherit (finalAttrs.finalPackage.passthru) rev-prefix;
-    };
-  };
-
-  meta = {
-    description = "LV2, VST3 & CLAP synthesizer plug-in (previously released as Vember Audio Surge)";
-    homepage = "https://surge-synthesizer.github.io";
-    license = lib.licenses.gpl3;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [
-      magnetophon
-      mrtnvgr
-    ];
-  };
-})
diff --git a/pkgs/by-name/su/surge-xt/clap-option.diff b/pkgs/by-name/su/surge-xt/clap-option.diff
new file mode 100644
index 000000000000..e01502c4d9f8
--- /dev/null
+++ b/pkgs/by-name/su/surge-xt/clap-option.diff
@@ -0,0 +1,21 @@
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 31bee8d5..834ee6f6 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -12,6 +12,8 @@ if (NOT SURGE_COMPILE_BLOCK_SIZE)
+   set(SURGE_COMPILE_BLOCK_SIZE 32)
+ endif()
+ 
++option(SURGE_BUILD_CLAP "Build Surge as a CLAP" ON)
++
+ set(SURGE_JUCE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/../libs/JUCE" CACHE STRING "Path to JUCE library source tree")
+ 
+ list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
+@@ -29,7 +31,6 @@ if(${CMAKE_VERSION} VERSION_LESS 3.21)
+   set(SURGE_BUILD_CLAP FALSE)
+ else()
+   message(STATUS "CMake version ${CMAKE_VERSION} allows CLAP build")
+-  set(SURGE_BUILD_CLAP TRUE)
+ endif()
+ 
+ if(SURGE_BUILD_CLAP)
diff --git a/pkgs/by-name/su/surge-xt/package.nix b/pkgs/by-name/su/surge-xt/package.nix
new file mode 100644
index 000000000000..3a2e22cb5574
--- /dev/null
+++ b/pkgs/by-name/su/surge-xt/package.nix
@@ -0,0 +1,105 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  freetype,
+  libjack2,
+  lv2,
+  libx11,
+  libxcursor,
+  libxext,
+  libxinerama,
+  libxrandr,
+
+  buildVST3 ? true,
+  buildLV2 ? true,
+  buildCLAP ? true,
+  buildStandalone ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "surge-xt";
+  version = "1.3.4";
+
+  src = fetchFromGitHub {
+    owner = "surge-synthesizer";
+    repo = "surge";
+    tag = "${finalAttrs.finalPackage.passthru.rev-prefix}${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-4b0H3ZioiXFc4KCeQReobwQZJBl6Ep2/8JlRIwvq/hQ=";
+  };
+
+  patches = [
+    # NOTE: merged in upstream, remove on package update
+    #     (https://github.com/surge-synthesizer/surge/pull/8202)
+    ./clap-option.diff
+  ];
+
+  postPatch = ''
+    # see https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991747333
+    export XDG_DOCUMENTS_DIR=$(mktemp -d)
+
+    # Required for CMake 4
+    # NOTE: libsamplerate is no longer used in Surge-XT, remove on package update
+    substituteInPlace libs/libsamplerate/CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 3.1..3.18)' \
+      'cmake_minimum_required(VERSION 4.0)'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    freetype
+    libjack2
+    libx11
+    libxcursor
+    libxext
+    libxinerama
+    libxrandr
+  ]
+  ++ lib.optionals buildLV2 [ lv2 ];
+
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "SURGE_SKIP_STANDALONE" (!buildStandalone))
+    (lib.cmakeBool "SURGE_SKIP_VST3" (!buildVST3))
+    (lib.cmakeBool "SURGE_BUILD_LV2" buildLV2)
+    (lib.cmakeBool "SURGE_BUILD_CLAP" buildCLAP)
+  ];
+
+  # JUCE dlopen's these at runtime, crashes without them
+  env.NIX_LDFLAGS = toString [
+    "-lX11"
+    "-lXext"
+    "-lXcursor"
+    "-lXinerama"
+    "-lXrandr"
+  ];
+
+  passthru = {
+    rev-prefix = "release_xt_";
+    updateScript = gitUpdater {
+      inherit (finalAttrs.finalPackage.passthru) rev-prefix;
+    };
+  };
+
+  meta = {
+    description = "LV2, VST3 & CLAP synthesizer plug-in (previously released as Vember Audio Surge)";
+    homepage = "https://surge-synthesizer.github.io";
+    license = lib.licenses.gpl3;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      magnetophon
+      mrtnvgr
+    ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8823598b6f53..bf77b8e4ea81 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1792,6 +1792,7 @@ mapAliases {
   sumalibs = throw "'sumalibs' has been removed as it was archived upstream and broken with GCC 14"; # Added 2025-06-14
   sumatra = throw "'sumatra' has been removed as it was archived upstream and broken with GCC 14"; # Added 2025-06-14
   sumneko-lua-language-server = throw "'sumneko-lua-language-server' has been renamed to/replaced by 'lua-language-server'"; # Converted to throw 2025-10-27
+  surge-XT = warnAlias "'surge-XT' has been renamed to 'surge-xt'" surge-xt; # Added 2026-02-12
   svt-av1-psy = warnAlias "'svt-av1-psy' has been replaced by 'svt-av1-psyex'" svt-av1-psyex; # Added 2026-01-10
   swig4 = throw "'swig4' has been renamed to/replaced by 'swig'"; # Converted to throw 2025-10-27
   swiProlog = throw "'swiProlog' has been renamed to/replaced by 'swi-prolog'"; # Converted to throw 2025-10-27
