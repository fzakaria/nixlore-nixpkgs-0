From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hal-hardware-analyzer: move to pkgs/by-name
Date: Wed, 24 Sep 2025 10:55:14 +0000
Message-ID: <445765.patch.21708aaeff6c@nixpkgs.nixlore.dev>
In-Reply-To: <445765@nixpkgs.nixlore.dev>
References: <445765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445765/commits/21708aaeff6c8b949eb2b51b29f588d1b4724b1f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hal-hardware-analyzer/default.nix         | 113 ------------------
 .../ha/hal-hardware-analyzer/package.nix      | 110 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 110 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
 create mode 100644 pkgs/by-name/ha/hal-hardware-analyzer/package.nix

diff --git a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix b/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
deleted file mode 100644
index 136834c6a294..000000000000
--- a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  lib,
-  stdenv,
-  boost,
-  cmake,
-  fetchFromGitHub,
-  graphviz,
-  igraph,
-  llvmPackages,
-  ninja,
-  nlohmann_json,
-  pkg-config,
-  python3Packages,
-  qtbase,
-  qtsvg,
-  quazip,
-  rapidjson,
-  spdlog,
-  verilator,
-  wrapQtAppsHook,
-  z3,
-}:
-
-stdenv.mkDerivation rec {
-  version = "4.5.0";
-  pname = "hal-hardware-analyzer";
-
-  src = fetchFromGitHub {
-    owner = "emsec";
-    repo = "hal";
-    tag = "v${version}";
-    hash = "sha256-4HLM/7JCDxWRWusGL4lUa8KXCn9pe3Vkr+lOxHOraNU=";
-  };
-
-  # make sure bundled dependencies don't get in the way - install also otherwise
-  # copies them in full to the output, bloating the package
-  postPatch = ''
-    shopt -s extglob
-    rm -rf deps/!(abc|sanitizers-cmake|subprocess)/*
-    shopt -u extglob
-    # https://github.com/emsec/hal/issues/602
-    sed -i 1i'#include <algorithm>' include/hal_core/utilities/utils.h
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtbase
-    qtsvg
-    boost
-    rapidjson
-    igraph
-    nlohmann_json
-    spdlog
-    graphviz
-    verilator
-    z3
-    quazip
-  ]
-  ++ (with python3Packages; [
-    python
-    pybind11
-  ])
-  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
-
-  cmakeFlags = with lib.versions; [
-    "-DHAL_VERSION_RETURN=${version}"
-    "-DHAL_VERSION_MAJOR=${major version}"
-    "-DHAL_VERSION_MINOR=${minor version}"
-    "-DHAL_VERSION_PATCH=${patch version}"
-    "-DHAL_VERSION_TWEAK=0"
-    "-DHAL_VERSION_ADDITIONAL_COMMITS=0"
-    "-DHAL_VERSION_DIRTY=false"
-    "-DHAL_VERSION_BROKEN=false"
-    "-DENABLE_INSTALL_LDCONFIG=off"
-    "-DUSE_VENDORED_PYBIND11=off"
-    "-DUSE_VENDORED_SPDLOG=off"
-    "-DUSE_VENDORED_QUAZIP=off"
-    "-DUSE_VENDORED_IGRAPH=off"
-    "-DUSE_VENDORED_NLOHMANN_JSON=off"
-    "-DBUILD_ALL_PLUGINS=on"
-  ];
-  # needed for macos build - this is why we use wrapQtAppsHook instead of
-  # the qt mkDerivation - the latter forcibly overrides this.
-  cmakeBuildType = "MinSizeRel";
-
-  # https://github.com/emsec/hal/issues/598
-  NIX_CFLAGS_COMPILE = lib.optional stdenv.hostPlatform.isAarch64 "-flax-vector-conversions";
-
-  # some plugins depend on other plugins and need to be able to load them
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    find $out/lib/hal_plugins -name '*.so*' | while read -r f ; do
-      patchelf --set-rpath "$(patchelf --print-rpath "$f"):$out/lib/hal_plugins" "$f"
-    done
-  '';
-
-  meta = with lib; {
-    changelog = "https://github.com/emsec/hal/blob/${src.tag}/CHANGELOG.md";
-    description = "Comprehensive reverse engineering and manipulation framework for gate-level netlists";
-    mainProgram = "hal";
-    homepage = "https://github.com/emsec/hal";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      ris
-      shamilton
-    ];
-  };
-}
diff --git a/pkgs/by-name/ha/hal-hardware-analyzer/package.nix b/pkgs/by-name/ha/hal-hardware-analyzer/package.nix
new file mode 100644
index 000000000000..418ad47d55ad
--- /dev/null
+++ b/pkgs/by-name/ha/hal-hardware-analyzer/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  boost,
+  cmake,
+  fetchFromGitHub,
+  graphviz,
+  igraph,
+  llvmPackages,
+  ninja,
+  nlohmann_json,
+  pkg-config,
+  python3Packages,
+  libsForQt5,
+  rapidjson,
+  spdlog,
+  verilator,
+  z3,
+}:
+
+stdenv.mkDerivation rec {
+  version = "4.5.0";
+  pname = "hal-hardware-analyzer";
+
+  src = fetchFromGitHub {
+    owner = "emsec";
+    repo = "hal";
+    tag = "v${version}";
+    hash = "sha256-4HLM/7JCDxWRWusGL4lUa8KXCn9pe3Vkr+lOxHOraNU=";
+  };
+
+  # make sure bundled dependencies don't get in the way - install also otherwise
+  # copies them in full to the output, bloating the package
+  postPatch = ''
+    shopt -s extglob
+    rm -rf deps/!(abc|sanitizers-cmake|subprocess)/*
+    shopt -u extglob
+    # https://github.com/emsec/hal/issues/602
+    sed -i 1i'#include <algorithm>' include/hal_core/utilities/utils.h
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+    boost
+    rapidjson
+    igraph
+    nlohmann_json
+    spdlog
+    graphviz
+    verilator
+    z3
+    libsForQt5.quazip
+  ]
+  ++ (with python3Packages; [
+    python
+    pybind11
+  ])
+  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
+
+  cmakeFlags = with lib.versions; [
+    "-DHAL_VERSION_RETURN=${version}"
+    "-DHAL_VERSION_MAJOR=${major version}"
+    "-DHAL_VERSION_MINOR=${minor version}"
+    "-DHAL_VERSION_PATCH=${patch version}"
+    "-DHAL_VERSION_TWEAK=0"
+    "-DHAL_VERSION_ADDITIONAL_COMMITS=0"
+    "-DHAL_VERSION_DIRTY=false"
+    "-DHAL_VERSION_BROKEN=false"
+    "-DENABLE_INSTALL_LDCONFIG=off"
+    "-DUSE_VENDORED_PYBIND11=off"
+    "-DUSE_VENDORED_SPDLOG=off"
+    "-DUSE_VENDORED_QUAZIP=off"
+    "-DUSE_VENDORED_IGRAPH=off"
+    "-DUSE_VENDORED_NLOHMANN_JSON=off"
+    "-DBUILD_ALL_PLUGINS=on"
+  ];
+  # needed for macos build - this is why we use wrapQtAppsHook instead of
+  # the qt mkDerivation - the latter forcibly overrides this.
+  cmakeBuildType = "MinSizeRel";
+
+  # https://github.com/emsec/hal/issues/598
+  NIX_CFLAGS_COMPILE = lib.optional stdenv.hostPlatform.isAarch64 "-flax-vector-conversions";
+
+  # some plugins depend on other plugins and need to be able to load them
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    find $out/lib/hal_plugins -name '*.so*' | while read -r f ; do
+      patchelf --set-rpath "$(patchelf --print-rpath "$f"):$out/lib/hal_plugins" "$f"
+    done
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/emsec/hal/blob/${src.tag}/CHANGELOG.md";
+    description = "Comprehensive reverse engineering and manipulation framework for gate-level netlists";
+    mainProgram = "hal";
+    homepage = "https://github.com/emsec/hal";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      ris
+      shamilton
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43851adceefb..b4f7958530f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3086,10 +3086,6 @@ with pkgs;
 
   haste-client = callPackage ../tools/misc/haste-client { };
 
-  hal-hardware-analyzer =
-    libsForQt5.callPackage ../applications/science/electronics/hal-hardware-analyzer
-      { };
-
   halide = callPackage ../development/compilers/halide {
     llvmPackages = llvmPackages_19;
   };
