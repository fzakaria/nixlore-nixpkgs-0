From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] draco: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:33 +0000
Message-ID: <479415.patch.fff893fe6325@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/fff893fe6325d0320cc9abbcfe0ea50d838b550c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/dr/draco/package.nix             | 79 +++++++++++++++++++
 pkgs/by-name/dr/draco/tinygltf.nix            | 31 ++++++++
 pkgs/development/libraries/draco/default.nix  | 78 ------------------
 pkgs/development/libraries/draco/tinygltf.nix | 31 --------
 pkgs/top-level/all-packages.nix               |  4 -
 5 files changed, 110 insertions(+), 113 deletions(-)
 create mode 100644 pkgs/by-name/dr/draco/package.nix
 create mode 100644 pkgs/by-name/dr/draco/tinygltf.nix
 delete mode 100644 pkgs/development/libraries/draco/default.nix
 delete mode 100644 pkgs/development/libraries/draco/tinygltf.nix

diff --git a/pkgs/by-name/dr/draco/package.nix b/pkgs/by-name/dr/draco/package.nix
new file mode 100644
index 000000000000..24352556e86a
--- /dev/null
+++ b/pkgs/by-name/dr/draco/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  callPackage,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  python3,
+  gtest,
+  withAnimation ? true,
+  withTranscoder ? true,
+  eigen,
+  ghc_filesystem,
+}:
+
+let
+  cmakeBool = b: if b then "ON" else "OFF";
+  tinygltf = callPackage ./tinygltf.nix { };
+in
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.5.7";
+  pname = "draco";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "draco";
+    rev = finalAttrs.version;
+    hash = "sha256-p0Mn4kGeBBKL7Hoz4IBgb6Go6MdkgE7WZgxAnt1tE/0=";
+    fetchSubmodules = true;
+  };
+
+  # ld: unknown option: --start-group
+  postPatch = ''
+    substituteInPlace cmake/draco_targets.cmake \
+      --replace "^Clang" "^AppleClang"
+  '';
+
+  buildInputs = [
+    gtest
+  ]
+  ++ lib.optionals withTranscoder [
+    eigen
+    ghc_filesystem
+    tinygltf
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  cmakeFlags = [
+    "-DDRACO_ANIMATION_ENCODING=${cmakeBool withAnimation}"
+    "-DDRACO_GOOGLETEST_PATH=${gtest}"
+    "-DBUILD_SHARED_LIBS=${cmakeBool true}"
+    "-DDRACO_TRANSCODER_SUPPORTED=${cmakeBool withTranscoder}"
+  ]
+  ++ lib.optionals withTranscoder [
+    "-DDRACO_EIGEN_PATH=${eigen}/include/eigen3"
+    "-DDRACO_FILESYSTEM_PATH=${ghc_filesystem}"
+    "-DDRACO_TINYGLTF_PATH=${tinygltf}"
+  ];
+
+  CXXFLAGS = [
+    # error: expected ')' before 'value' in 'explicit GltfValue(uint8_t value)'
+    "-include cstdint"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Library for compressing and decompressing 3D geometric meshes and point clouds";
+    homepage = "https://google.github.io/draco/";
+    changelog = "https://github.com/google/draco/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jansol ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/dr/draco/tinygltf.nix b/pkgs/by-name/dr/draco/tinygltf.nix
new file mode 100644
index 000000000000..85433ff963ad
--- /dev/null
+++ b/pkgs/by-name/dr/draco/tinygltf.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  version = "2.8.7";
+  pname = "tinygltf";
+
+  src = fetchFromGitHub {
+    owner = "syoyo";
+    repo = "tinygltf";
+    rev = "v${version}";
+    hash = "sha256-uQlv+mUWnqUJIXnPf2pVuRg1akcXAfqyBIzPPmm4Np4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Header only C++11 tiny glTF 2.0 library";
+    homepage = "https://github.com/syoyo/tinygltf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jansol ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/draco/default.nix b/pkgs/development/libraries/draco/default.nix
deleted file mode 100644
index d165b96ea1e3..000000000000
--- a/pkgs/development/libraries/draco/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nix-update-script,
-  cmake,
-  python3,
-  gtest,
-  withAnimation ? true,
-  withTranscoder ? true,
-  eigen,
-  ghc_filesystem,
-  tinygltf,
-}:
-
-let
-  cmakeBool = b: if b then "ON" else "OFF";
-in
-stdenv.mkDerivation (finalAttrs: {
-  version = "1.5.7";
-  pname = "draco";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "draco";
-    rev = finalAttrs.version;
-    hash = "sha256-p0Mn4kGeBBKL7Hoz4IBgb6Go6MdkgE7WZgxAnt1tE/0=";
-    fetchSubmodules = true;
-  };
-
-  # ld: unknown option: --start-group
-  postPatch = ''
-    substituteInPlace cmake/draco_targets.cmake \
-      --replace "^Clang" "^AppleClang"
-  '';
-
-  buildInputs = [
-    gtest
-  ]
-  ++ lib.optionals withTranscoder [
-    eigen
-    ghc_filesystem
-    tinygltf
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    python3
-  ];
-
-  cmakeFlags = [
-    "-DDRACO_ANIMATION_ENCODING=${cmakeBool withAnimation}"
-    "-DDRACO_GOOGLETEST_PATH=${gtest}"
-    "-DBUILD_SHARED_LIBS=${cmakeBool true}"
-    "-DDRACO_TRANSCODER_SUPPORTED=${cmakeBool withTranscoder}"
-  ]
-  ++ lib.optionals withTranscoder [
-    "-DDRACO_EIGEN_PATH=${eigen}/include/eigen3"
-    "-DDRACO_FILESYSTEM_PATH=${ghc_filesystem}"
-    "-DDRACO_TINYGLTF_PATH=${tinygltf}"
-  ];
-
-  CXXFLAGS = [
-    # error: expected ')' before 'value' in 'explicit GltfValue(uint8_t value)'
-    "-include cstdint"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Library for compressing and decompressing 3D geometric meshes and point clouds";
-    homepage = "https://google.github.io/draco/";
-    changelog = "https://github.com/google/draco/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jansol ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/libraries/draco/tinygltf.nix b/pkgs/development/libraries/draco/tinygltf.nix
deleted file mode 100644
index 85433ff963ad..000000000000
--- a/pkgs/development/libraries/draco/tinygltf.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nix-update-script,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  version = "2.8.7";
-  pname = "tinygltf";
-
-  src = fetchFromGitHub {
-    owner = "syoyo";
-    repo = "tinygltf";
-    rev = "v${version}";
-    hash = "sha256-uQlv+mUWnqUJIXnPf2pVuRg1akcXAfqyBIzPPmm4Np4=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Header only C++11 tiny glTF 2.0 library";
-    homepage = "https://github.com/syoyo/tinygltf";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jansol ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0614a500516..bf52a865aea1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6682,10 +6682,6 @@ with pkgs;
   db60 = callPackage ../development/libraries/db/db-6.0.nix { };
   db62 = callPackage ../development/libraries/db/db-6.2.nix { };
 
-  draco = callPackage ../development/libraries/draco {
-    tinygltf = callPackage ../development/libraries/draco/tinygltf.nix { };
-  };
-
   # Multi-arch "drivers" which we want to build for i686.
   driversi686Linux = recurseIntoAttrs {
     inherit (pkgsi686Linux)
