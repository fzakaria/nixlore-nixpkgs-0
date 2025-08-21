From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/40] nest: move to by-name
Date: Thu, 21 Aug 2025 16:51:49 +0000
Message-ID: <435614.patch.47a1c7e207eb@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/47a1c7e207ebb73c1928f330b60286ad925becf7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/nest/default.nix          | 91 -------------------
 pkgs/by-name/ne/nest/package.nix              | 91 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 92 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/science/biology/nest/default.nix
 create mode 100644 pkgs/by-name/ne/nest/package.nix

diff --git a/pkgs/applications/science/biology/nest/default.nix b/pkgs/applications/science/biology/nest/default.nix
deleted file mode 100644
index 827e0a2f417a..000000000000
--- a/pkgs/applications/science/biology/nest/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  testers,
-  cmake,
-  gsl,
-  libtool,
-  findutils,
-  llvmPackages,
-  mpi,
-  nest,
-  pkg-config,
-  boost,
-  python3,
-  readline,
-  withPython ? false,
-  withMpi ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nest";
-  version = "3.8";
-
-  src = fetchFromGitHub {
-    owner = "nest";
-    repo = "nest-simulator";
-    rev = "v${version}";
-    hash = "sha256-hysOe1ZZpCClVOGo0+UeCP7imAakXrZlnJ4V95zfiyA=";
-  };
-
-  postPatch = ''
-    patchShebangs cmake/CheckFiles/check_return_val.sh
-    # fix PyNEST installation path
-    # it expects CMAKE_INSTALL_LIBDIR to be relative
-    substituteInPlace cmake/ProcessOptions.cmake \
-      --replace "\''${CMAKE_INSTALL_LIBDIR}/python" "lib/python"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    findutils
-  ];
-
-  buildInputs = [
-    gsl
-    readline
-    libtool # libltdl
-    boost
-  ]
-  ++ lib.optionals withPython [
-    python3
-    python3.pkgs.cython
-  ]
-  ++ lib.optional withMpi mpi
-  ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
-
-  propagatedBuildInputs = with python3.pkgs; [
-    numpy
-  ];
-
-  cmakeFlags = [
-    "-Dwith-python=${if withPython then "ON" else "OFF"}"
-    "-Dwith-mpi=${if withMpi then "ON" else "OFF"}"
-    "-Dwith-openmp=ON"
-  ];
-
-  postInstall = ''
-    # Alternative to autoPatchElf, moves libraries where
-    # Nest expects them to be
-    find $out/lib/nest -exec ln -s {} $out/lib \;
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = nest;
-    command = "nest --version";
-  };
-
-  meta = {
-    description = "Command line tool for simulating neural networks";
-    homepage = "https://www.nest-simulator.org/";
-    changelog = "https://github.com/nest/nest-simulator/releases/tag/v${version}";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      jiegec
-      davidcromp
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/ne/nest/package.nix b/pkgs/by-name/ne/nest/package.nix
new file mode 100644
index 000000000000..827e0a2f417a
--- /dev/null
+++ b/pkgs/by-name/ne/nest/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  testers,
+  cmake,
+  gsl,
+  libtool,
+  findutils,
+  llvmPackages,
+  mpi,
+  nest,
+  pkg-config,
+  boost,
+  python3,
+  readline,
+  withPython ? false,
+  withMpi ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nest";
+  version = "3.8";
+
+  src = fetchFromGitHub {
+    owner = "nest";
+    repo = "nest-simulator";
+    rev = "v${version}";
+    hash = "sha256-hysOe1ZZpCClVOGo0+UeCP7imAakXrZlnJ4V95zfiyA=";
+  };
+
+  postPatch = ''
+    patchShebangs cmake/CheckFiles/check_return_val.sh
+    # fix PyNEST installation path
+    # it expects CMAKE_INSTALL_LIBDIR to be relative
+    substituteInPlace cmake/ProcessOptions.cmake \
+      --replace "\''${CMAKE_INSTALL_LIBDIR}/python" "lib/python"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    findutils
+  ];
+
+  buildInputs = [
+    gsl
+    readline
+    libtool # libltdl
+    boost
+  ]
+  ++ lib.optionals withPython [
+    python3
+    python3.pkgs.cython
+  ]
+  ++ lib.optional withMpi mpi
+  ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
+
+  propagatedBuildInputs = with python3.pkgs; [
+    numpy
+  ];
+
+  cmakeFlags = [
+    "-Dwith-python=${if withPython then "ON" else "OFF"}"
+    "-Dwith-mpi=${if withMpi then "ON" else "OFF"}"
+    "-Dwith-openmp=ON"
+  ];
+
+  postInstall = ''
+    # Alternative to autoPatchElf, moves libraries where
+    # Nest expects them to be
+    find $out/lib/nest -exec ln -s {} $out/lib \;
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = nest;
+    command = "nest --version";
+  };
+
+  meta = {
+    description = "Command line tool for simulating neural networks";
+    homepage = "https://www.nest-simulator.org/";
+    changelog = "https://github.com/nest/nest-simulator/releases/tag/v${version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      jiegec
+      davidcromp
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d50c4a123674..b64cc9b1c3b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14780,9 +14780,7 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
-  nest = callPackage ../applications/science/biology/nest { };
-
-  nest-mpi = callPackage ../applications/science/biology/nest { withMpi = true; };
+  nest-mpi = nest.override { withMpi = true; };
 
   neuron-mpi = neuron.override { useMpi = true; };
 
