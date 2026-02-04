From: "trivaris" <git@trivaris.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] millennium: Merge x64 and x32 libraries, add source patches that will automatically inject shims and assets for steam-millennium
Date: Wed, 04 Feb 2026 21:13:28 +0000
Message-ID: <487045.patch.e8c64222118d@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045/commits/e8c64222118d4094d1eb3c14f764a57853a279e0
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/millennium/millennium-32.nix  | 138 ----------------
 pkgs/by-name/mi/millennium/millennium-64.nix  | 102 ------------
 pkgs/by-name/mi/millennium/package.nix        | 147 ++++++++++++++----
 .../patches/add_compile_definitions.diff      |  13 ++
 .../patches/inject_assets_shims.diff          |  22 +++
 5 files changed, 151 insertions(+), 271 deletions(-)
 delete mode 100644 pkgs/by-name/mi/millennium/millennium-32.nix
 delete mode 100644 pkgs/by-name/mi/millennium/millennium-64.nix
 create mode 100644 pkgs/by-name/mi/millennium/patches/add_compile_definitions.diff
 create mode 100644 pkgs/by-name/mi/millennium/patches/inject_assets_shims.diff

diff --git a/pkgs/by-name/mi/millennium/millennium-32.nix b/pkgs/by-name/mi/millennium/millennium-32.nix
deleted file mode 100644
index f9cd5552d484..000000000000
--- a/pkgs/by-name/mi/millennium/millennium-32.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{
-  cmake,
-  ninja,
-  pkg-config,
-  git,
-  cacert,
-  pkgsi686Linux,
-
-  lib,
-
-  inputs,
-  millennium-python ? pkgsi686Linux.python311,
-  millennium-shims,
-  millennium-frontend,
-}:
-pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
-  pname = "millennium-32";
-  version = "2.34.0";
-
-  src = inputs.millennium-src;
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    git
-  ];
-
-  buildInputs = [
-    pkgsi686Linux.gtk3
-    pkgsi686Linux.libpsl
-    pkgsi686Linux.openssl
-    pkgsi686Linux.libxtst
-    millennium-python
-    cacert
-  ];
-
-  cmakeGenerator = "Ninja";
-  cmakeBuildType = "Release";
-  enableParallelBuilding = true;
-
-  cmakeFlags = [
-    "-DGITHUB_ACTION_BUILD=ON"
-    "-DDISTRO_NIX=ON"
-    "-DNIX_FRONTEND=${millennium-frontend}/share/frontend"
-    "-DNIX_SHIMS=${millennium-shims}/share/millennium/shims"
-    "-DNIX_PYTHON=${millennium-python}"
-    "-DNIX_PYTHON_LIB=${millennium-python}/lib/libpython${millennium-python.pythonVersion}.so"
-    "-DCURL_CA_BUNDLE=${cacert}/etc/ssl/certs/ca-bundle.crt"
-    "-DCURL_CA_PATH=${cacert}/etc/ssl/certs"
-  ];
-
-  postPatch = ''
-    mkdir -p deps
-
-    prepare_dep() {
-      local name="$1"
-      local src="$2"
-      echo "[Nix Millennium Build Setup] Preparing dependency: $name"
-      cp -r --no-preserve=mode "$src" "deps/$name"
-      chmod -R u+w "deps/$name"
-    }
-
-    echo "[Nix Millennium Build Setup] Copying all inputs..."
-    ${
-      let
-        deps = [
-          "zlib"
-          "luajit"
-          "luajson"
-          "minhook"
-          "mini"
-          "websocketpp"
-          "fmt"
-          "json"
-          "libgit2"
-          "minizip"
-          "curl"
-          "incbin"
-          "asio"
-          "abseil"
-          "re2"
-        ];
-      in
-      lib.concatStrings (map (dep: "prepare_dep ${dep} \"${inputs."${dep}-src"}\"\n") deps)
-    }
-
-    echo "[Nix Millennium Build Setup] Initializing Git..."
-    export HOME=$(pwd)
-    git config --global init.defaultBranch main
-    git config --global user.email "nix-build@localhost"
-    git config --global user.name "Nix Build"
-    git init
-    git add .
-    git commit -m "Dummy commit for build" > /dev/null 2>&1
-
-    git init deps/luajit
-    git -C deps/luajit add .
-    git -C deps/luajit commit -m "Dummy Commit for Nix Build" > /dev/null 2>&1
-    chmod -R u+rwx deps/
-
-    echo "[Nix] Patching root CMakeLists to IGNORE 64-bit source..."
-    sed -i '/add_subdirectory.*src\/hhx64)/s/^/#/' CMakeLists.txt
-
-    echo "[Nix] Patching src/CMakeLists.txt to replace dynamic target reference..."
-    sed -i 's|\$<TARGET_FILE:hhx64>|libmillennium_hhx64.so|g' src/CMakeLists.txt
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-    cmake --build .
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/
-    install -Dm755 src/libmillennium_x86.so                      $out/lib/libmillennium_x86.so
-    install -Dm755 src/boot/linux/libmillennium_bootstrap_86x.so $out/lib/libmillennium_bootstrap_86x.so
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://steambrew.app/";
-    license = lib.licenses.mit;
-    description = "32-bit Millennium Library for interfacing with the 32-bit Steam frontend";
-
-    maintainers = [
-      lib.maintainers.trivaris
-    ];
-
-    platforms = [
-      "i686-linux"
-    ];
-  };
-})
diff --git a/pkgs/by-name/mi/millennium/millennium-64.nix b/pkgs/by-name/mi/millennium/millennium-64.nix
deleted file mode 100644
index ac35e33f238f..000000000000
--- a/pkgs/by-name/mi/millennium/millennium-64.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  cmake,
-  ninja,
-  pkg-config,
-  git,
-  cacert,
-
-  lib,
-  stdenv,
-
-  inputs,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "millennium-64";
-  version = "2.34.0";
-
-  src = inputs.millennium-src;
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    git
-  ];
-
-  buildInputs = [
-    cacert
-  ];
-
-  cmakeGenerator = "Ninja";
-  cmakeBuildType = "Release";
-  enableParallelBuilding = true;
-
-  cmakeFlags = [
-    "-DGITHUB_ACTION_BUILD=ON"
-    "-DDISTRO_NIX=ON"
-    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
-  ];
-
-  postPatch = ''
-    mkdir -p deps
-
-    prepare_dep() {
-      local name="$1"
-      local src="$2"
-      echo "[Nix Millennium Build Setup] Preparing dependency: $name"
-      cp -r --no-preserve=mode "$src" "deps/$name"
-      chmod -R u+w "deps/$name"
-    }
-
-    echo "[Nix Millennium Build Setup] Copying flake inputs to local writable directories"
-    prepare_dep abseil "${inputs.abseil-src}"
-    prepare_dep re2 "${inputs.re2-src}"
-
-    echo "[Nix Millennium Build Setup] Initializing Git Repos and adding Dummy Commits"
-    echo "[Nix Millennium Build Setup] Dummy commits are used to determine versions, but flake inputs strip git history, causing issues"
-
-    export HOME=$(pwd)
-
-    git config --global init.defaultBranch main
-    git config --global user.email "nix-build@localhost"
-    git config --global user.name "Nix Build"
-
-    git init
-    git add .
-    git commit -m "Dummy commit for build" > /dev/null 2>&1
-
-    chmod -R u+rwx deps/
-
-    echo "[Nix] Patching CMakeLists to IGNORE 32-bit source..."
-    sed -i '/add_subdirectory.*src)/s/^/#/' CMakeLists.txt
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-    cmake --build .
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/
-    install -Dm755 src/hhx64/libmillennium_hhx64.so $out/lib/libmillennium_hhx64.so
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://steambrew.app/";
-    license = lib.licenses.mit;
-    description = "Main Millennium Library used to load and apply plugins and themes";
-
-    maintainers = [
-      lib.maintainers.trivaris
-    ];
-
-    platforms = [
-      "x86_64-linux"
-    ];
-  };
-})
diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
index b4ac95e83f72..24d2e6f2a062 100644
--- a/pkgs/by-name/mi/millennium/package.nix
+++ b/pkgs/by-name/mi/millennium/package.nix
@@ -1,9 +1,16 @@
 {
+  cmake,
+  gcc_multi,
+  ninja,
+  pkg-config,
+  git,
+  cacert,
+  pkgsi686Linux,
+
   lib,
-  stdenv,
+  multiStdenv,
   callPackage,
   fetchFromGitHub,
-  pkgsi686Linux,
 
   sourcesJson ? ./sources.json,
   inputs ? builtins.mapAttrs (name: info: fetchFromGitHub info) (lib.importJSON sourcesJson),
@@ -12,38 +19,12 @@
   millennium-shims ? callPackage ./shims.nix { inherit (inputs) millennium-src; },
   millennium-assets ? callPackage ./assets.nix { inherit (inputs) millennium-src; },
   millennium-frontend ? callPackage ./frontend.nix { inherit (inputs) millennium-src; },
-
-  millennium-64 ? (callPackage ./millennium-64.nix { inherit inputs; }),
-
-  millennium-32 ? (
-    callPackage ./millennium-32.nix {
-      inherit
-        inputs
-        millennium-shims
-        millennium-frontend
-        millennium-python
-        ;
-    }
-  ),
 }:
-stdenv.mkDerivation {
+multiStdenv.mkDerivation (finalAttrs: {
   pname = "millennium";
   version = "2.34.0";
 
-  phases = [
-    "installPhase"
-    "fixupPhase"
-  ];
-
-  installPhase = ''
-    mkdir -p $out/lib
-
-    echo "Merging 32-bit libraries..."
-    cp -v ${millennium-32}/lib/*.so $out/lib/
-
-    echo "Merging 64-bit libraries..."
-    cp -v ${millennium-64}/lib/*.so $out/lib/
-  '';
+  src = inputs.millennium-src;
 
   passthru = {
     assets = millennium-assets;
@@ -52,6 +33,110 @@ stdenv.mkDerivation {
     python = millennium-python;
   };
 
+  patches = [
+    ./patches/inject_assets_shims.diff
+    ./patches/add_compile_definitions.diff
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    gcc_multi
+    ninja
+    pkg-config
+    git
+  ];
+
+  buildInputs = [
+    pkgsi686Linux.gtk3
+    pkgsi686Linux.libpsl
+    pkgsi686Linux.openssl
+    pkgsi686Linux.libxtst
+    millennium-python
+    cacert
+  ];
+
+  cmakeGenerator = "Ninja";
+  cmakeBuildType = "Release";
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+    "-DCMAKE_CXX_FLAGS=-m32"
+    "-DCMAKE_C_FLAGS=-m32"
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DGITHUB_ACTION_BUILD=ON"
+    "-DDISTRO_NIX=ON"
+    "-DNIX_FRONTEND=${millennium-frontend}/share/frontend"
+    "-DNIX_SHIMS=${millennium-shims}/share/millennium/shims"
+    "-DNIX_ASSETS=${millennium-assets}/share/millennium/assets"
+    "-DNIX_PYTHON=${millennium-python}"
+    "-DNIX_PYTHON_LIB=${millennium-python}/lib/libpython${millennium-python.pythonVersion}.so"
+    "-DCURL_CA_BUNDLE=${cacert}/etc/ssl/certs/ca-bundle.crt"
+    "-DCURL_CA_PATH=${cacert}/etc/ssl/certs"
+  ];
+
+  postPatch = ''
+    mkdir -p deps
+
+    prepare_dep() {
+      local name="$1"
+      local src="$2"
+      echo "[Nix Millennium Build Setup] Preparing dependency: $name"
+      cp -r --no-preserve=mode "$src" "deps/$name"
+      chmod -R u+w "deps/$name"
+    }
+
+    echo "[Nix Millennium Build Setup] Copying all inputs..."
+    ${
+      let
+        deps = [
+          "zlib"
+          "luajit"
+          "luajson"
+          "minhook"
+          "mini"
+          "websocketpp"
+          "fmt"
+          "json"
+          "libgit2"
+          "minizip"
+          "curl"
+          "incbin"
+          "asio"
+          "abseil"
+          "re2"
+        ];
+      in
+      lib.concatStrings (map (dep: "prepare_dep ${dep} \"${inputs."${dep}-src"}\"\n") deps)
+    }
+
+    echo "[Nix Millennium Build Setup] Initializing Git..."
+    export HOME=$(pwd)
+    git config --global init.defaultBranch main
+    git config --global user.email "nix-build@localhost"
+    git config --global user.name "Nix Build"
+    git init
+    git add .
+    git commit -m "Dummy commit for build" > /dev/null 2>&1
+
+    git init deps/luajit
+    git -C deps/luajit add .
+    git -C deps/luajit commit -m "Dummy Commit for Nix Build" > /dev/null 2>&1
+    chmod -R u+rwx deps/
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/
+    install -Dm755 src/libmillennium_x86.so                      $out/lib/libmillennium_x86.so
+    install -Dm755 src/boot/linux/libmillennium_bootstrap_86x.so $out/lib/libmillennium_bootstrap_86x.so
+    install -Dm755 src/hhx64/libmillennium_hhx64.so              $out/lib/libmillennium_hhx64.so
+
+    ln -s          $out/lib/libmillennium_bootstrap_86x.so       $out/lib/libXtst.so.6
+
+    runHook postInstall
+  '';
+
   meta = {
     homepage = "https://steambrew.app/";
     license = lib.licenses.mit;
@@ -67,4 +152,4 @@ stdenv.mkDerivation {
       "x86_64-linux"
     ];
   };
-}
+})
diff --git a/pkgs/by-name/mi/millennium/patches/add_compile_definitions.diff b/pkgs/by-name/mi/millennium/patches/add_compile_definitions.diff
new file mode 100644
index 000000000000..9a30be274844
--- /dev/null
+++ b/pkgs/by-name/mi/millennium/patches/add_compile_definitions.diff
@@ -0,0 +1,13 @@
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 0cceb9ba..c8d88e60 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -210,6 +210,8 @@ elseif(UNIX)
+     target_compile_definitions(Millennium PRIVATE MILLENNIUM__UPDATE_SCRIPT_PROMPT="${MILLENNIUM__UPDATE_SCRIPT_PROMPT}")
+     if(DISTRO_NIX)
+         target_compile_definitions(Millennium PRIVATE DISTRO_NIX)
++        target_compile_definitions(Millennium PRIVATE NIX_ASSETS="${NIX_ASSETS}")
++        target_compile_definitions(Millennium PRIVATE NIX_SHIMS="${NIX_SHIMS}")
+     endif()
+ endif()
+ 
diff --git a/pkgs/by-name/mi/millennium/patches/inject_assets_shims.diff b/pkgs/by-name/mi/millennium/patches/inject_assets_shims.diff
new file mode 100644
index 000000000000..21ca7967f658
--- /dev/null
+++ b/pkgs/by-name/mi/millennium/patches/inject_assets_shims.diff
@@ -0,0 +1,22 @@
+diff --git a/src/sys/env.cc b/src/sys/env.cc
+index 72185291..a7e58a53 100644
+--- a/src/sys/env.cc
++++ b/src/sys/env.cc
+@@ -158,6 +158,8 @@ void SetupEnvironmentVariables()
+ #else
+ #ifdef _WIN32
+     const auto shimsPath = SystemIO::GetInstallPath().string() + "/ext/data/shims";
++#elif DISTRO_NIX
++    const auto shimsPath = NIX_SHIMS;
+ #elif __linux__
+     const auto shimsPath = "/usr/share/millennium/shims";
+ #elif __APPLE__
+@@ -170,6 +172,8 @@ void SetupEnvironmentVariables()
+ #else
+ #ifdef _WIN32
+     const auto assetsPath = SystemIO::GetInstallPath().string() + "/ext/data/assets";
++#elif DISTRO_NIX
++    const auto assetsPath = NIX_ASSETS;
+ #elif __linux__
+     const auto assetsPath = "/usr/share/millennium/assets";
+ #elif __APPLE__
