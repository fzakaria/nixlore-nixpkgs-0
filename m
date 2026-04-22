From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minc_tools: migrate to by-name
Date: Wed, 22 Apr 2026 20:57:24 +0000
Message-ID: <512527.patch.f7677c31039f@nixpkgs.nixlore.dev>
In-Reply-To: <512527@nixpkgs.nixlore.dev>
References: <512527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512527/commits/f7677c31039f9d11fe0b723499f2e7166583eba5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/minc-tools/default.nix    | 76 ----------------
 pkgs/by-name/mi/minc_tools/package.nix        | 89 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 89 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/applications/science/biology/minc-tools/default.nix
 create mode 100644 pkgs/by-name/mi/minc_tools/package.nix

diff --git a/pkgs/applications/science/biology/minc-tools/default.nix b/pkgs/applications/science/biology/minc-tools/default.nix
deleted file mode 100644
index a5d60ed8cae6..000000000000
--- a/pkgs/applications/science/biology/minc-tools/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  makeWrapper,
-  flex,
-  bison,
-  perl,
-  TextFormat,
-  libminc,
-  libjpeg,
-  nifticlib,
-  zlib,
-}:
-
-stdenv.mkDerivation {
-  pname = "minc-tools";
-  version = "2.3.06-unstable-2024-11-28";
-
-  src = fetchFromGitHub {
-    owner = "BIC-MNI";
-    repo = "minc-tools";
-    rev = "a72077d92266f9ea4c49b6dd3efd5766b81a104c";
-    hash = "sha256-YafO5UjeADO/658Xm973JtqldRYkGQ4v8m1oNJoZrbM=";
-  };
-
-  # Fix for CMake > 4 in which the old policy for CMP0026 was removed.
-  # Note this breaks the tests, but they are not enabled anyway.
-  # Upstream issue: https://github.com/BIC-MNI/minc-tools/issues/123
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail "SET CMP0026 OLD" "SET CMP0026 NEW"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    flex
-    bison
-    makeWrapper
-  ];
-
-  buildInputs = [
-    libminc
-    libjpeg
-    nifticlib
-    zlib
-  ];
-
-  propagatedBuildInputs = [
-    perl
-    TextFormat
-  ];
-
-  cmakeFlags = [
-    "-DLIBMINC_DIR=${libminc}/lib/cmake"
-    "-DZNZ_INCLUDE_DIR=${nifticlib}/include/nifti"
-    "-DNIFTI_INCLUDE_DIR=${nifticlib}/include/nifti"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-D_FillValue=NC_FillValue";
-
-  postFixup = ''
-    for prog in minccomplete minchistory mincpik; do
-      wrapProgram $out/bin/$prog --prefix PERL5LIB : $PERL5LIB
-    done
-  '';
-
-  meta = {
-    homepage = "https://github.com/BIC-MNI/minc-tools";
-    description = "Command-line utilities for working with MINC files";
-    maintainers = with lib.maintainers; [ bcdarwin ];
-    platforms = lib.platforms.unix;
-    license = lib.licenses.free;
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/by-name/mi/minc_tools/package.nix b/pkgs/by-name/mi/minc_tools/package.nix
new file mode 100644
index 000000000000..0baa08b201bd
--- /dev/null
+++ b/pkgs/by-name/mi/minc_tools/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  makeWrapper,
+  flex,
+  bison,
+  perlPackages,
+  libminc,
+  libjpeg,
+  nifticlib,
+  zlib,
+}:
+
+let
+  inherit (perlPackages) perl TextFormat;
+in
+
+stdenv.mkDerivation {
+  pname = "minc-tools";
+  version = "2.3.06-unstable-2024-11-28";
+
+  src = fetchFromGitHub {
+    owner = "BIC-MNI";
+    repo = "minc-tools";
+    rev = "a72077d92266f9ea4c49b6dd3efd5766b81a104c";
+    hash = "sha256-YafO5UjeADO/658Xm973JtqldRYkGQ4v8m1oNJoZrbM=";
+  };
+
+  # Fix for CMake > 4 in which the old policy for CMP0026 was removed.
+  # Note this breaks the tests, but they are not enabled anyway.
+  # Upstream issue: https://github.com/BIC-MNI/minc-tools/issues/123
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail "SET CMP0026 OLD" "SET CMP0026 NEW"
+
+    # FIX: Rename the colliding NAN token to MINC_NAN in the flex/bison parser files
+    sed -i 's/\bNAN\b/MINC_NAN/g' progs/minccalc/gram.y progs/minccalc/lex.l
+
+    # FIX: Rename the colliding fdiv function to avoid glibc 2.42 <math.h> conflicts
+    sed -i 's/\bfdiv\b/minc_fdiv/g' progs/mincblob/mincblob.c
+
+    # FIX: Remove legacy unprototyped C declarations that break under GCC 15 strictness
+    sed -i 's/, \*mat_create()//g' conversion/minctoecat/ecat_write.c
+    sed -i 's/\*fopen(), //g' conversion/minctoecat/ecat_write.c
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    flex
+    bison
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libminc
+    libjpeg
+    nifticlib
+    zlib
+  ];
+
+  propagatedBuildInputs = [
+    perl
+    TextFormat
+  ];
+
+  cmakeFlags = [
+    "-DLIBMINC_DIR=${libminc}/lib/cmake"
+    "-DZNZ_INCLUDE_DIR=${nifticlib}/include/nifti"
+    "-DNIFTI_INCLUDE_DIR=${nifticlib}/include/nifti"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-D_FillValue=NC_FillValue";
+
+  postFixup = ''
+    for prog in minccomplete minchistory mincpik; do
+      wrapProgram $out/bin/$prog --prefix PERL5LIB : $PERL5LIB
+    done
+  '';
+
+  meta = {
+    homepage = "https://github.com/BIC-MNI/minc-tools";
+    description = "Command-line utilities for working with MINC files";
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.free;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86c043c419e6..71e2e4cc76a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11398,10 +11398,6 @@ with pkgs;
     useRx3d = true;
   };
 
-  minc_tools = callPackage ../applications/science/biology/minc-tools {
-    inherit (perlPackages) perl TextFormat;
-  };
-
   raxml-mpi = raxml.override { useMpi = true; };
 
   ### SCIENCE/MACHINE LEARNING
