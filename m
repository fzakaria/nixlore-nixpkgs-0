From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mirtk: move to pkgs/by-name
Date: Thu, 31 Jul 2025 18:26:21 +0000
Message-ID: <429914.patch.677c2617d3aa@nixpkgs.nixlore.dev>
In-Reply-To: <429914@nixpkgs.nixlore.dev>
References: <429914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429914/commits/677c2617d3aa287320f14cd220988d846a956c27
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mirtk/package.nix             | 70 +++++++++++++++++++
 .../science/biology/mirtk/default.nix         | 70 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 70 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/mi/mirtk/package.nix
 delete mode 100644 pkgs/development/libraries/science/biology/mirtk/default.nix

diff --git a/pkgs/by-name/mi/mirtk/package.nix b/pkgs/by-name/mi/mirtk/package.nix
new file mode 100644
index 000000000000..e1fbd437fef0
--- /dev/null
+++ b/pkgs/by-name/mi/mirtk/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+  boost186,
+  eigen,
+  libGLU,
+  fltk,
+  vtk,
+  zlib,
+  tbb,
+}:
+
+stdenv.mkDerivation {
+  pname = "mirtk";
+  version = "unstable-2022-07-22";
+
+  src = fetchFromGitHub {
+    owner = "BioMedIA";
+    repo = "MIRTK";
+    rev = "973ce2fe3f9508dec68892dbf97cca39067aa3d6";
+    hash = "sha256-vKgkDrbyGOcbaYlxys1duC8ZNG0Y2nqh3TtSQ06Ox0Q=";
+    fetchSubmodules = true;
+  };
+
+  cmakeFlags = [
+    "-DWITH_VTK=ON"
+    "-DMODULE_Deformable=ON"
+    "-DMODULE_Mapping=ON"
+    "-DMODULE_Scripting=ON"
+    "-DMODULE_Viewer=ON"
+    "-DMODULE_DrawEM=OFF"
+    "-DWITH_TBB=ON"
+    "-DWITH_GIFTICLIB=ON"
+    "-DWITH_NIFTILIB=ON"
+  ];
+
+  # tests don't seem to be maintained and gtest fails to link with BUILD_TESTING=ON;
+  # unclear if specific to Nixpkgs
+  doCheck = false;
+
+  postInstall = ''
+    install -Dm644 -t "$out/share/bash-completion/completions/mirtk" share/completion/bash/mirtk
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-changes-meaning";
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    boost186
+    eigen
+    fltk
+    libGLU
+    python3
+    tbb
+    vtk
+    zlib
+  ];
+
+  meta = {
+    homepage = "https://github.com/BioMedIA/MIRTK";
+    description = "Medical image registration library and tools";
+    mainProgram = "mirtk";
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/development/libraries/science/biology/mirtk/default.nix b/pkgs/development/libraries/science/biology/mirtk/default.nix
deleted file mode 100644
index e1fbd437fef0..000000000000
--- a/pkgs/development/libraries/science/biology/mirtk/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  python3,
-  boost186,
-  eigen,
-  libGLU,
-  fltk,
-  vtk,
-  zlib,
-  tbb,
-}:
-
-stdenv.mkDerivation {
-  pname = "mirtk";
-  version = "unstable-2022-07-22";
-
-  src = fetchFromGitHub {
-    owner = "BioMedIA";
-    repo = "MIRTK";
-    rev = "973ce2fe3f9508dec68892dbf97cca39067aa3d6";
-    hash = "sha256-vKgkDrbyGOcbaYlxys1duC8ZNG0Y2nqh3TtSQ06Ox0Q=";
-    fetchSubmodules = true;
-  };
-
-  cmakeFlags = [
-    "-DWITH_VTK=ON"
-    "-DMODULE_Deformable=ON"
-    "-DMODULE_Mapping=ON"
-    "-DMODULE_Scripting=ON"
-    "-DMODULE_Viewer=ON"
-    "-DMODULE_DrawEM=OFF"
-    "-DWITH_TBB=ON"
-    "-DWITH_GIFTICLIB=ON"
-    "-DWITH_NIFTILIB=ON"
-  ];
-
-  # tests don't seem to be maintained and gtest fails to link with BUILD_TESTING=ON;
-  # unclear if specific to Nixpkgs
-  doCheck = false;
-
-  postInstall = ''
-    install -Dm644 -t "$out/share/bash-completion/completions/mirtk" share/completion/bash/mirtk
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-changes-meaning";
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    boost186
-    eigen
-    fltk
-    libGLU
-    python3
-    tbb
-    vtk
-    zlib
-  ];
-
-  meta = {
-    homepage = "https://github.com/BioMedIA/MIRTK";
-    description = "Medical image registration library and tools";
-    mainProgram = "mirtk";
-    maintainers = with lib.maintainers; [ bcdarwin ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c0e8e814fa9..845dd4b14a36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15201,8 +15201,6 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
-  mirtk = callPackage ../development/libraries/science/biology/mirtk { };
-
   nest = callPackage ../applications/science/biology/nest { };
 
   nest-mpi = callPackage ../applications/science/biology/nest { withMpi = true; };
