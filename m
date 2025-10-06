From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openmvg: move to by-name
Date: Mon, 06 Oct 2025 12:19:58 +0000
Message-ID: <449115.patch.3fe3a4a47a3a@nixpkgs.nixlore.dev>
In-Reply-To: <449115@nixpkgs.nixlore.dev>
References: <449115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449115/commits/3fe3a4a47a3a55be4795e0513937ee27f7fc998f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/openmvg/default.nix          | 96 -------------------
 pkgs/by-name/op/openmvg/package.nix           | 96 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 96 insertions(+), 100 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/openmvg/default.nix
 create mode 100644 pkgs/by-name/op/openmvg/package.nix

diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
deleted file mode 100644
index 8f757c3ae865..000000000000
--- a/pkgs/applications/science/misc/openmvg/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  cereal,
-  ceres-solver,
-  clp,
-  coin-utils,
-  eigen,
-  lemon-graph,
-  libjpeg,
-  libpng,
-  libtiff,
-  nix-update-script,
-  openmp,
-  osi,
-  zlib,
-  enableShared ? !stdenv.hostPlatform.isStatic,
-  enableExamples ? false,
-  enableDocs ? false,
-}:
-
-stdenv.mkDerivation rec {
-  version = "2.1";
-  pname = "openmvg";
-
-  src = fetchFromGitHub {
-    owner = "openmvg";
-    repo = "openmvg";
-    rev = "v${version}";
-    hash = "sha256-vG+tW9Gl/DAUL8DeY+rJVDJH/oMPH3XyZMUgzjtwFv0=";
-  };
-
-  # Pretend we checked out the dependency submodules
-  postPatch = ''
-    mkdir src/dependencies/cereal/include
-  '';
-
-  buildInputs = [
-    cereal
-    ceres-solver
-    clp
-    coin-utils
-    eigen
-    lemon-graph
-    libjpeg
-    libpng
-    libtiff
-    openmp
-    osi
-    zlib
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  # flann is missing because the lz4 dependency isn't propagated: https://github.com/openMVG/openMVG/issues/1265
-  cmakeFlags = [
-    "-DOpenMVG_BUILD_EXAMPLES=${if enableExamples then "ON" else "OFF"}"
-    "-DOpenMVG_BUILD_DOC=${if enableDocs then "ON" else "OFF"}"
-    "-DTARGET_ARCHITECTURE=generic"
-    "-DCLP_INCLUDE_DIR_HINTS=${lib.getDev clp}/include"
-    "-DCOINUTILS_INCLUDE_DIR_HINTS=${lib.getDev coin-utils}/include"
-    "-DLEMON_INCLUDE_DIR_HINTS=${lib.getDev lemon-graph}/include"
-    "-DOSI_INCLUDE_DIR_HINTS=${lib.getDev osi}/include"
-  ]
-  ++ lib.optional enableShared "-DOpenMVG_BUILD_SHARED=ON";
-
-  cmakeDir = "./src";
-
-  dontUseCmakeBuildDir = true;
-
-  # This can be enabled, but it will exhause virtual memory on most machines.
-  enableParallelBuilding = false;
-
-  # Without hardeningDisable, certain flags are passed to the compile that break the build (primarily string format errors)
-  hardeningDisable = [ "all" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
-    description = "Library for computer-vision scientists and targeted for the Multiple View Geometry community";
-    homepage = "https://openmvg.readthedocs.io/en/latest/";
-    license = lib.licenses.mpl20;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      mdaiter
-      bouk
-    ];
-  };
-}
diff --git a/pkgs/by-name/op/openmvg/package.nix b/pkgs/by-name/op/openmvg/package.nix
new file mode 100644
index 000000000000..c4cf862a4730
--- /dev/null
+++ b/pkgs/by-name/op/openmvg/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  cereal,
+  ceres-solver,
+  clp,
+  coin-utils,
+  eigen,
+  lemon-graph,
+  libjpeg,
+  libpng,
+  libtiff,
+  nix-update-script,
+  llvmPackages,
+  osi,
+  zlib,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  enableExamples ? false,
+  enableDocs ? false,
+}:
+
+stdenv.mkDerivation rec {
+  version = "2.1";
+  pname = "openmvg";
+
+  src = fetchFromGitHub {
+    owner = "openmvg";
+    repo = "openmvg";
+    rev = "v${version}";
+    hash = "sha256-vG+tW9Gl/DAUL8DeY+rJVDJH/oMPH3XyZMUgzjtwFv0=";
+  };
+
+  # Pretend we checked out the dependency submodules
+  postPatch = ''
+    mkdir src/dependencies/cereal/include
+  '';
+
+  buildInputs = [
+    cereal
+    ceres-solver
+    clp
+    coin-utils
+    eigen
+    lemon-graph
+    libjpeg
+    libpng
+    libtiff
+    llvmPackages.openmp
+    osi
+    zlib
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  # flann is missing because the lz4 dependency isn't propagated: https://github.com/openMVG/openMVG/issues/1265
+  cmakeFlags = [
+    "-DOpenMVG_BUILD_EXAMPLES=${if enableExamples then "ON" else "OFF"}"
+    "-DOpenMVG_BUILD_DOC=${if enableDocs then "ON" else "OFF"}"
+    "-DTARGET_ARCHITECTURE=generic"
+    "-DCLP_INCLUDE_DIR_HINTS=${lib.getDev clp}/include"
+    "-DCOINUTILS_INCLUDE_DIR_HINTS=${lib.getDev coin-utils}/include"
+    "-DLEMON_INCLUDE_DIR_HINTS=${lib.getDev lemon-graph}/include"
+    "-DOSI_INCLUDE_DIR_HINTS=${lib.getDev osi}/include"
+  ]
+  ++ lib.optional enableShared "-DOpenMVG_BUILD_SHARED=ON";
+
+  cmakeDir = "./src";
+
+  dontUseCmakeBuildDir = true;
+
+  # This can be enabled, but it will exhause virtual memory on most machines.
+  enableParallelBuilding = false;
+
+  # Without hardeningDisable, certain flags are passed to the compile that break the build (primarily string format errors)
+  hardeningDisable = [ "all" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
+    description = "Library for computer-vision scientists and targeted for the Multiple View Geometry community";
+    homepage = "https://openmvg.readthedocs.io/en/latest/";
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      mdaiter
+      bouk
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61842614a10b..764e7985b0ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3636,10 +3636,6 @@ with pkgs;
 
   openhantek6022 = libsForQt5.callPackage ../applications/science/electronics/openhantek6022 { };
 
-  openmvg = callPackage ../applications/science/misc/openmvg {
-    inherit (llvmPackages) openmp;
-  };
-
   openmvs = callPackage ../applications/science/misc/openmvs {
     inherit (llvmPackages) openmp;
   };
