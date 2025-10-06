From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmvs: move to by-name, cleanup
Date: Mon, 06 Oct 2025 22:42:12 +0000
Message-ID: <449277.patch.aaa76b744ac0@nixpkgs.nixlore.dev>
In-Reply-To: <449277@nixpkgs.nixlore.dev>
References: <449277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449277/commits/aaa76b744ac08259706ee1444fe3254f9e3dcb08
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/openmvs/default.nix          | 107 -----------------
 pkgs/by-name/op/openmvs/package.nix           | 113 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 113 insertions(+), 111 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/openmvs/default.nix
 create mode 100644 pkgs/by-name/op/openmvs/package.nix

diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
deleted file mode 100644
index ff6d7bf9faac..000000000000
--- a/pkgs/applications/science/misc/openmvs/default.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  boost,
-  ceres-solver,
-  cgal,
-  cmake,
-  eigen,
-  fetchFromGitHub,
-  glfw,
-  gmp,
-  libjxl,
-  libjpeg,
-  libpng,
-  libtiff,
-  mpfr,
-  nanoflann,
-  opencv,
-  openmp,
-  pkg-config,
-  python3Packages,
-  stdenv,
-  vcg,
-  zstd,
-}:
-
-let
-  boostWithZstd = boost.overrideAttrs (old: {
-    buildInputs = old.buildInputs ++ [ zstd ];
-  });
-in
-stdenv.mkDerivation rec {
-  version = "2.4.0";
-  pname = "openmvs";
-
-  src = fetchFromGitHub {
-    owner = "cdcseacave";
-    repo = "openmvs";
-    rev = "v${version}";
-    hash = "sha256-0tL2tqHYBQMGL9k+NqTUxieWuDP3YB6X9DcXYnlGWWg=";
-    fetchSubmodules = true;
-  };
-
-  # SSE is enabled by default
-  cmakeFlags = [
-    (lib.cmakeFeature "Python3_EXECUTABLE" (lib.getExe python3Packages.python))
-  ]
-  ++ lib.optional (!stdenv.hostPlatform.isx86_64) "-DOpenMVS_USE_SSE=OFF";
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      'FIND_PACKAGE(Boost REQUIRED COMPONENTS iostreams program_options system serialization OPTIONAL_COMPONENTS ''${Boost_EXTRA_COMPONENTS})' \
-      'FIND_PACKAGE(Boost REQUIRED COMPONENTS iostreams program_options serialization OPTIONAL_COMPONENTS ''${Boost_EXTRA_COMPONENTS})'
-  '';
-
-  buildInputs = [
-    boostWithZstd
-    ceres-solver
-    cgal
-    eigen
-    glfw
-    gmp
-    libjxl
-    libjpeg
-    libpng
-    libtiff
-    mpfr
-    nanoflann
-    opencv
-    openmp
-    vcg
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    python3Packages.python
-  ];
-
-  postInstall = ''
-    mv $out/bin/OpenMVS/* $out/bin
-    rmdir $out/bin/OpenMVS
-    rm $out/bin/Tests
-  '';
-
-  doCheck = true;
-
-  checkPhase = ''
-    runHook preCheck
-    ${lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) ''
-      export KMP_AFFINITY=disabled
-      export OMP_PROC_BIND=false
-    ''}
-    ctest --output-on-failure
-    runHook postCheck
-  '';
-
-  meta = {
-    description = "Open Multi-View Stereo reconstruction library";
-    homepage = "https://github.com/cdcseacave/openMVS";
-    license = lib.licenses.agpl3Only;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      bouk
-      miniharinn
-    ];
-  };
-}
diff --git a/pkgs/by-name/op/openmvs/package.nix b/pkgs/by-name/op/openmvs/package.nix
new file mode 100644
index 000000000000..3a089ae20a08
--- /dev/null
+++ b/pkgs/by-name/op/openmvs/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  boost,
+  ceres-solver,
+  cgal,
+  cmake,
+  eigen,
+  fetchFromGitHub,
+  glfw,
+  gmp,
+  libjxl,
+  libjpeg,
+  libpng,
+  libtiff,
+  mpfr,
+  nanoflann,
+  nix-update-script,
+  llvmPackages,
+  opencv,
+  pkg-config,
+  python3Packages,
+  stdenv,
+  vcg,
+  zstd,
+}:
+
+let
+  boostWithZstd = boost.overrideAttrs (old: {
+    buildInputs = old.buildInputs ++ [ zstd ];
+  });
+in
+stdenv.mkDerivation (finalAttrs: {
+  version = "2.4.0";
+  pname = "openmvs";
+
+  src = fetchFromGitHub {
+    owner = "cdcseacave";
+    repo = "openmvs";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-0tL2tqHYBQMGL9k+NqTUxieWuDP3YB6X9DcXYnlGWWg=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'FIND_PACKAGE(Boost REQUIRED COMPONENTS iostreams program_options system serialization OPTIONAL_COMPONENTS ''${Boost_EXTRA_COMPONENTS})' \
+      'FIND_PACKAGE(Boost REQUIRED COMPONENTS iostreams program_options serialization OPTIONAL_COMPONENTS ''${Boost_EXTRA_COMPONENTS})'
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeFeature "Python3_EXECUTABLE" (lib.getExe python3Packages.python))
+  ]
+  # SSE is enabled by default
+  ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
+    (lib.cmakeBool "OpenMVS_USE_SSE" false)
+  ];
+
+  buildInputs = [
+    boostWithZstd
+    ceres-solver
+    cgal
+    eigen
+    glfw
+    gmp
+    libjxl
+    libjpeg
+    libpng
+    libtiff
+    mpfr
+    nanoflann
+    opencv
+    llvmPackages.openmp
+    vcg
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3Packages.python
+  ];
+
+  postInstall = ''
+    mv $out/bin/OpenMVS/* $out/bin
+    rmdir $out/bin/OpenMVS
+    rm $out/bin/Tests
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    ${lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) ''
+      export KMP_AFFINITY=disabled
+      export OMP_PROC_BIND=false
+    ''}
+    ctest --output-on-failure
+    runHook postCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open Multi-View Stereo reconstruction library";
+    homepage = "https://github.com/cdcseacave/openMVS";
+    changelog = "https://github.com/cdcseacave/openMVS/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      bouk
+      miniharinn
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17754b9aa31d..ec92562a1abc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2608,10 +2608,6 @@ with pkgs;
 
   open-interpreter = with python3Packages; toPythonApplication open-interpreter;
 
-  openmvs = callPackage ../applications/science/misc/openmvs {
-    inherit (llvmPackages) openmp;
-  };
-
   openntpd_nixos = openntpd.override {
     privsepUser = "ntp";
     privsepPath = "/var/empty";
