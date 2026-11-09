From: "sheepforce" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] cp2k: 2026.2 -> 2026.2-unstable-2026-11-05
Date: Mon, 09 Nov 2026 15:34:01 +0000
Message-ID: <585531.patch.b60c8be6ab5e@nixpkgs.nixlore.dev>
In-Reply-To: <585531@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531/commits/b60c8be6ab5ef4635e8d459b0ec2fb8564504ff1
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM-5.2 in Kilo-Code 7.8.8
---
 pkgs/by-name/cp/cp2k/package.nix              | 55 ++++++++++++-------
 .../cp/cp2k/remove-compiler-options.patch     | 50 +++++++++++------
 .../cp/cp2k/sirius-7.12-finalize-api.patch    | 15 -----
 3 files changed, 67 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/cp/cp2k/sirius-7.12-finalize-api.patch

diff --git a/pkgs/by-name/cp/cp2k/package.nix b/pkgs/by-name/cp/cp2k/package.nix
index 2c9c2d1415ed..a4bc5ea50b91 100644
--- a/pkgs/by-name/cp/cp2k/package.nix
+++ b/pkgs/by-name/cp/cp2k/package.nix
@@ -36,6 +36,7 @@
   toml-f,
   greenx,
   gmp,
+  libwignernj,
   addDriverRunpath,
   enableElpa ? false,
   elpa,
@@ -107,19 +108,31 @@ let
       inherit (self) mctc-lib mstore toml-f;
     };
 
-    tblite = tblite.override {
-      buildType = "cmake";
-      inherit (self)
-        mctc-lib
-        mstore
-        toml-f
-        multicharge
-        dftd4
-        simple-dftd3
-        ;
-    };
+    tblite =
+      (tblite.override {
+        buildType = "cmake";
+        inherit (self)
+          mctc-lib
+          mstore
+          toml-f
+          multicharge
+          dftd4
+          simple-dftd3
+          ;
+      }).overrideAttrs
+        (_: {
+          # ddX and trexio don't provide CMake config files
+          cmakeFlags = [
+            (lib.cmakeBool "TBLITE_WITH_DDX" false)
+            (lib.cmakeBool "TBLITE_WITH_HDF5" true)
+            (lib.cmakeBool "TBLITE_WITH_TREXIO" false)
+            (lib.cmakeBool "TBLITE_WITH_MPI" false)
+            (lib.cmakeBool "TBLITE_WITH_SCALAPACK" false)
+          ];
+        });
 
     sirius = sirius.override {
+      libxc = libxc_7;
       inherit (self)
         mctc-lib
         toml-f
@@ -133,7 +146,9 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cp2k";
-  version = "2026.2";
+  # Using a post-v2026.2 commit because tblite 0.8.0 / dftd4 4.3.0 support
+  # (PRs #6190, #6218, #6424) was merged after the v2026.2 release.
+  version = "2026.2-unstable-2026-11-05";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -141,8 +156,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "cp2k";
     repo = "cp2k";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ojG00n6KiaDW9vLgw/sIrhS8ceyh1mmlxgacw8KfMnA=";
+    rev = "bc428196533ec1afec9844324d6ed8d98daaa661";
+    hash = "sha256-0EPNftfFulFZMJUnia/GW5pB0d9kswuJTwpd7IN87I4=";
     fetchSubmodules = true;
   };
 
@@ -153,11 +168,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Fix pkg-config path generation
     ./pkgconfig.patch
-
-    # SIRIUS 7.12 removed the call_fftw_fin argument from sirius_finalize()
-    ./sirius-7.12-finalize-api.patch
   ];
 
+  postPatch = ''
+    patchShebangs tools exts/dbcsr/tools/build_utils exts/dbcsr/.cp2k
+  '';
+
   nativeBuildInputs = [
     python3
     cmake
@@ -195,6 +211,7 @@ stdenv.mkDerivation (finalAttrs: {
     trexio
     greenx
     gmp
+    libwignernj
     grimmeCmake.dftd4
     grimmeCmake.simple-dftd3
     grimmeCmake.tblite
@@ -219,10 +236,6 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [ (lib.getBin mpi) ];
   propagatedUserEnvPkgs = [ mpi ];
 
-  postPatch = ''
-    patchShebangs tools exts/dbcsr/tools/build_utils exts/dbcsr/.cp2k
-  '';
-
   cmakeFlags = [
     (lib.strings.cmakeBool "CP2K_USE_DFTD4" true)
     (lib.strings.cmakeBool "CP2K_USE_TBLITE" true)
diff --git a/pkgs/by-name/cp/cp2k/remove-compiler-options.patch b/pkgs/by-name/cp/cp2k/remove-compiler-options.patch
index e6cf81494aa3..85b95706e221 100644
--- a/pkgs/by-name/cp/cp2k/remove-compiler-options.patch
+++ b/pkgs/by-name/cp/cp2k/remove-compiler-options.patch
@@ -1,35 +1,51 @@
-diff --git a/src/start/cp2k.F b/src/start/cp2k.F
-index f69146ea3..a195f0620 100644
---- a/src/start/cp2k.F
-+++ b/src/start/cp2k.F
-@@ -58,8 +58,7 @@ PROGRAM cp2k
-    USE input_cp2k,                      ONLY: create_cp2k_root_section
+--- a/src/start/cp2k.F	2026-11-11 15:46:16.839624788 +0100
++++ b/src/start/cp2k.F	2026-11-11 15:46:16.921625041 +0100
+@@ -58,8 +58,7 @@
     USE input_section_types,             ONLY: section_release,&
                                                section_type
+    USE iso_c_binding,                   ONLY: C_NULL_CHAR
 -   USE iso_fortran_env,                 ONLY: compiler_options,&
 -                                              compiler_version
 +   USE iso_fortran_env,                 ONLY: compiler_version
     USE kinds,                           ONLY: default_path_length
-    USE machine,                         ONLY: default_output_unit
- #include "../base/base_uses.f90"
-@@ -70,7 +69,6 @@ PROGRAM cp2k
+    USE machine,                         ONLY: default_error_unit,&
+                                               default_output_unit,&
+@@ -75,7 +74,6 @@
                                             arg_att, command
     CHARACTER(LEN=default_path_length), &
        DIMENSION(:, :), ALLOCATABLE      :: initial_variables, initial_variables_tmp
 -   CHARACTER(LEN=:), ALLOCATABLE        :: compiler_options_string
-    INTEGER                              :: output_unit, l, i, var_set_sep, inp_var_idx
+    INTEGER                              :: cpuid, cpuid_static, output_unit, l, i, var_set_sep, inp_var_idx
     INTEGER                              :: ierr, i_arg
     LOGICAL                              :: check, usage, echo_input, command_line_error
-@@ -328,14 +326,6 @@ PROGRAM cp2k
-                WRITE (output_unit, "(T2,A)") cp2k_version, &
-                   "Source code revision "//TRIM(compile_revision), &
-                   TRIM(cp2k_flags())
--               compiler_options_string = compiler_options()
+@@ -343,32 +341,6 @@
+                ! The trailing NUL character bounds the in-place prefix replacement of
+                ! package managers like conda to this string, which would otherwise
+                ! shift and corrupt the subsequent string literals in the binary
+-               compiler_options_string = compiler_options()//C_NULL_CHAR
+-               l = INDEX(compiler_options_string, C_NULL_CHAR) - 1
 -               WRITE (output_unit, "(T2,A,A)") "compiler: ", compiler_version()
+-               cpuid = m_cpuid()
+-               cpuid_static = m_cpuid_static()
+-               IF ((cpuid > 0) .OR. (cpuid_static > 0)) THEN
+-                  WRITE (output_unit, "(T2,A,1X,I6,1X,A)") &
+-                     "compiler target: cpuid", cpuid_static, "("//TRIM(m_cpuid_name(cpuid_static))//")"
+-                  IF (cpuid /= cpuid_static) THEN
+-                     WRITE (output_unit, "(T2,A,1X,I6,1X,A)") &
+-                        "current: cpuid", cpuid, "("//TRIM(m_cpuid_name(cpuid))//")"
+-                  END IF
+-               END IF
+-               IF (m_cpuid_vlen(cpuid_static) < m_cpuid_vlen(cpuid)) THEN
+-                  WRITE (output_unit, "(T2,A)") &
+-                     "WARNING: The compiler target used to build this binary does not "// &
+-                     "enable all instruction-set extensions available on this CPU. "// &
+-                     "Consider reconfiguring and rebuilding CP2K for this target system "// &
+-                     "to enable them."
+-               END IF
 -               WRITE (output_unit, "(T2,A)") "compiler options:"
--               DO i = 0, (LEN(compiler_options_string) - 1)/68
+-               DO i = 0, (l - 1)/68
 -                  WRITE (output_unit, "(T4,A)") &
--                     compiler_options_string(i*68 + 1:MIN(LEN(compiler_options_string), (i + 1)*68))
+-                     compiler_options_string(i*68 + 1:MIN(l, (i + 1)*68))
 -               END DO
 -               DEALLOCATE (compiler_options_string)
              END IF
diff --git a/pkgs/by-name/cp/cp2k/sirius-7.12-finalize-api.patch b/pkgs/by-name/cp/cp2k/sirius-7.12-finalize-api.patch
deleted file mode 100644
index 91a0505fab74..000000000000
--- a/pkgs/by-name/cp/cp2k/sirius-7.12-finalize-api.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-SIRIUS 7.12 removed the call_fftw_fin argument from sirius_finalize().
-The third argument is now error_code (integer, optional), so drop the
-third .FALSE. that was previously passed for call_fftw_fin.
-
---- a/src/sirius_interface.F
-+++ b/src/sirius_interface.F
-@@ -123,7 +123,7 @@
- !> \author JHU
- ! **************************************************************************************************
-    SUBROUTINE cp_sirius_finalize()
--      CALL sirius_finalize(.FALSE., .FALSE., .FALSE.)
-+      CALL sirius_finalize(.FALSE., .FALSE.)
-    END SUBROUTINE cp_sirius_finalize
- 
- !***************************************************************************************************
