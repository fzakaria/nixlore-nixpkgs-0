From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mcfm: migrate to by-name, fix cmake version
Date: Mon, 16 Feb 2026 19:48:38 +0000
Message-ID: <491127.patch.2d60dacd9036@nixpkgs.nixlore.dev>
In-Reply-To: <491127@nixpkgs.nixlore.dev>
References: <491127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491127/commits/2d60dacd903608c2991481a094ea4509d58739a4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/physics/MCFM/default.nix          | 43 ---------------
 pkgs/by-name/mc/MCFM/package.nix              | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ---
 3 files changed, 53 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/science/physics/MCFM/default.nix
 create mode 100644 pkgs/by-name/mc/MCFM/package.nix

diff --git a/pkgs/applications/science/physics/MCFM/default.nix b/pkgs/applications/science/physics/MCFM/default.nix
deleted file mode 100644
index 98b028c4da75..000000000000
--- a/pkgs/applications/science/physics/MCFM/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  gfortran,
-  lhapdf,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "MCFM";
-  version = "10.0.1";
-
-  src = fetchurl {
-    url = "https://mcfm.fnal.gov/downloads/${pname}-${version}.tar.gz";
-    sha256 = "sha256-3Dg4KoILb0XhgGkzItDh/1opCtYrrIvtbuALYqPUvE8=";
-  };
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace 'target_link_libraries(mcfm lhapdf_lib)' \
-                'target_link_libraries(mcfm ''${lhapdf_lib})'
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    gfortran
-  ];
-  buildInputs = [ lhapdf ];
-
-  cmakeFlags = [
-    "-Duse_external_lhapdf=ON"
-    "-Duse_internal_lhapdf=OFF"
-  ];
-
-  meta = {
-    description = "Monte Carlo for FeMtobarn processes";
-    homepage = "https://mcfm.fnal.gov";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ veprbl ];
-    platforms = lib.platforms.x86_64;
-  };
-}
diff --git a/pkgs/by-name/mc/MCFM/package.nix b/pkgs/by-name/mc/MCFM/package.nix
new file mode 100644
index 000000000000..4ed8058f37d2
--- /dev/null
+++ b/pkgs/by-name/mc/MCFM/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchurl,
+  cmake,
+  gfortran,
+  gccStdenv,
+  lhapdf,
+}:
+let
+  stdenv = gccStdenv;
+  lhapdf' = lhapdf.override {
+    stdenv = gccStdenv;
+    python3 = null;
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "MCFM";
+  version = "10.0.1";
+
+  src = fetchurl {
+    url = "https://mcfm.fnal.gov/downloads/${pname}-${version}.tar.gz";
+    sha256 = "sha256-3Dg4KoILb0XhgGkzItDh/1opCtYrrIvtbuALYqPUvE8=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'target_link_libraries(mcfm lhapdf_lib)' \
+                'target_link_libraries(mcfm ''${lhapdf_lib})'
+
+    substituteInPlace qcdloop-2.0.5/CMakeLists.txt \
+    --replace-fail 'cmake_minimum_required (VERSION 3.0.2)' \
+    'cmake_minimum_required (VERSION 3.15)'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+  ];
+  buildInputs = [ lhapdf' ];
+
+  cmakeFlags = [
+    "-Duse_external_lhapdf=ON"
+    "-Duse_internal_lhapdf=OFF"
+  ];
+
+  meta = {
+    description = "Monte Carlo for FeMtobarn processes";
+    homepage = "https://mcfm.fnal.gov";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ veprbl ];
+    platforms = lib.platforms.x86_64;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e012505a0156..6ab4fb2e4518 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12069,14 +12069,6 @@ with pkgs;
 
   ### SCIENCE/PHYSICS
 
-  mcfm = callPackage ../applications/science/physics/MCFM {
-    stdenv = gccStdenv;
-    lhapdf = lhapdf.override {
-      stdenv = gccStdenv;
-      python3 = null;
-    };
-  };
-
   xflr5 = libsForQt5.callPackage ../applications/science/physics/xflr5 { };
 
   ### SCIENCE/LOGIC
