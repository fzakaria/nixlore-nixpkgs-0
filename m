From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sirius: 7.10.0 -> 7.12.0
Date: Fri, 16 Oct 2026 13:36:54 +0000
Message-ID: <574846.patch.70d793c41b70@nixpkgs.nixlore.dev>
In-Reply-To: <574846@nixpkgs.nixlore.dev>
References: <574846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574846/commits/70d793c41b70f8f3b17d4a0007493c7708b05a1e
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cp/cp2k/sirius-7.12-finalize-api.patch        | 15 +++++++++++++++
 pkgs/by-name/si/sirius/package.nix                | 13 +++++++++++--
 2 files changed, 26 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/cp/cp2k/sirius-7.12-finalize-api.patch

diff --git a/pkgs/by-name/cp/cp2k/sirius-7.12-finalize-api.patch b/pkgs/by-name/cp/cp2k/sirius-7.12-finalize-api.patch
new file mode 100644
index 000000000000..91a0505fab74
--- /dev/null
+++ b/pkgs/by-name/cp/cp2k/sirius-7.12-finalize-api.patch
@@ -0,0 +1,15 @@
+SIRIUS 7.12 removed the call_fftw_fin argument from sirius_finalize().
+The third argument is now error_code (integer, optional), so drop the
+third .FALSE. that was previously passed for call_fftw_fin.
+
+--- a/src/sirius_interface.F
++++ b/src/sirius_interface.F
+@@ -123,7 +123,7 @@
+ !> \author JHU
+ ! **************************************************************************************************
+    SUBROUTINE cp_sirius_finalize()
+-      CALL sirius_finalize(.FALSE., .FALSE., .FALSE.)
++      CALL sirius_finalize(.FALSE., .FALSE.)
+    END SUBROUTINE cp_sirius_finalize
+ 
+ !***************************************************************************************************
diff --git a/pkgs/by-name/si/sirius/package.nix b/pkgs/by-name/si/sirius/package.nix
index 99e785836334..6481ed441105 100644
--- a/pkgs/by-name/si/sirius/package.nix
+++ b/pkgs/by-name/si/sirius/package.nix
@@ -22,6 +22,7 @@
   boost,
   eigen,
   libvdwxc,
+  fftwMpi,
   dftd4,
   simple-dftd3,
   mctc-lib,
@@ -53,7 +54,7 @@ assert enablePython -> pythonPackages != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SIRIUS";
-  version = "7.10.0";
+  version = "7.12.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -62,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "electronic-structure";
     repo = "SIRIUS";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cq4ajtAJXfIH1B866FYhgROMSwd7nsbXf/6kbSwJAso=";
+    hash = "sha256-9PlXyJLfunbinsZM6V3PFklqY/JWJkbVD8/vvkIsywA=";
   };
 
   postPatch = ''
@@ -72,6 +73,13 @@ stdenv.mkDerivation (finalAttrs: {
     # Python module to avoid compilation errors.
     substituteInPlace python_module/CMakeLists.txt \
       --replace-fail "set(CMAKE_CXX_STANDARD 17)" "set(CMAKE_CXX_STANDARD 20)"
+
+    # siriusConfig.cmake uses find_library with NO_DEFAULT_PATH to locate
+    # libsirius_cxx, but with split outputs the library lives in $out/lib
+    # while the config is in $dev. Remove NO_DEFAULT_PATH so the library
+    # can be found across outputs.
+    substituteInPlace cmake/siriusConfig.cmake.in \
+      --replace-fail "NO_DEFAULT_PATH" ""
   '';
 
   outputs = [
@@ -104,6 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     eigen
     libvdwxc
+    fftwMpi
     jonquil
     simple-dftd3
     dftd4
