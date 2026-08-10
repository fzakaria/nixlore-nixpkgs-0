From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vector-blf: init at 2.4.2
Date: Mon, 10 Aug 2026 13:32:28 +0000
Message-ID: <551146.patch.5190a5acb04e@nixpkgs.nixlore.dev>
In-Reply-To: <551146@nixpkgs.nixlore.dev>
References: <551146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551146/commits/5190a5acb04ef13a46489ec58bd1e5c217b3b4f3
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vector-blf/001-fix-cstdint-include.patch  | 24 ++++++++
 .../vector-blf/002-fix-pkg-config-file.patch  | 14 +++++
 .../ve/vector-blf/003-fix-boost-cmake.patch   | 13 ++++
 pkgs/by-name/ve/vector-blf/package.nix        | 60 +++++++++++++++++++
 4 files changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/ve/vector-blf/001-fix-cstdint-include.patch
 create mode 100644 pkgs/by-name/ve/vector-blf/002-fix-pkg-config-file.patch
 create mode 100644 pkgs/by-name/ve/vector-blf/003-fix-boost-cmake.patch
 create mode 100644 pkgs/by-name/ve/vector-blf/package.nix

diff --git a/pkgs/by-name/ve/vector-blf/001-fix-cstdint-include.patch b/pkgs/by-name/ve/vector-blf/001-fix-cstdint-include.patch
new file mode 100644
index 000000000000..9f57f854edc2
--- /dev/null
+++ b/pkgs/by-name/ve/vector-blf/001-fix-cstdint-include.patch
@@ -0,0 +1,24 @@
+diff --git a/src/Vector/BLF/FileStatistics.h b/src/Vector/BLF/FileStatistics.h
+index 2e507c2..6fc25b8 100644
+--- a/src/Vector/BLF/FileStatistics.h
++++ b/src/Vector/BLF/FileStatistics.h
+@@ -6,6 +6,7 @@
+ 
+ #include <Vector/BLF/platform.h>
+ 
++#include <cstdint>
+ #include <array>
+ 
+ #include <Vector/BLF/AbstractFile.h>
+diff --git a/src/Vector/BLF/ObjectHeaderBase.h b/src/Vector/BLF/ObjectHeaderBase.h
+index 4fb9407..b72ed6d 100644
+--- a/src/Vector/BLF/ObjectHeaderBase.h
++++ b/src/Vector/BLF/ObjectHeaderBase.h
+@@ -10,6 +10,7 @@
+ 
+ #include <Vector/BLF/vector_blf_export.h>
+ 
++#include <cstdint>
+ namespace Vector {
+ namespace BLF {
+ 
\ No newline at end of file
diff --git a/pkgs/by-name/ve/vector-blf/002-fix-pkg-config-file.patch b/pkgs/by-name/ve/vector-blf/002-fix-pkg-config-file.patch
new file mode 100644
index 000000000000..25cbcf7a6e0a
--- /dev/null
+++ b/pkgs/by-name/ve/vector-blf/002-fix-pkg-config-file.patch
@@ -0,0 +1,14 @@
+diff --git a/src/Vector/BLF/Vector_BLF.pc.in b/src/Vector/BLF/Vector_BLF.pc.in
+index b3cb36f..0e20bf8 100644
+--- a/src/Vector/BLF/Vector_BLF.pc.in
++++ b/src/Vector/BLF/Vector_BLF.pc.in
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+ 
+ Name: @PROJECT_NAME@
+ Description: @CPACK_PACKAGE_DESCRIPTION_SUMMARY@
\ No newline at end of file
diff --git a/pkgs/by-name/ve/vector-blf/003-fix-boost-cmake.patch b/pkgs/by-name/ve/vector-blf/003-fix-boost-cmake.patch
new file mode 100644
index 000000000000..acb6f2a8bf92
--- /dev/null
+++ b/pkgs/by-name/ve/vector-blf/003-fix-boost-cmake.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 82da81b..750d075 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -45,7 +45,7 @@ if(OPTION_RUN_CPPCHECK)
+ endif()
+ if(OPTION_BUILD_TESTS)
+     enable_testing()
+-    find_package(Boost 1.55 COMPONENTS system filesystem unit_test_framework REQUIRED)
++    find_package(Boost 1.55 CONFIG REQUIRED COMPONENTS filesystem unit_test_framework)
+ endif()
+ if(OPTION_ADD_LCOV)
+     find_package(LCOV REQUIRED)
\ No newline at end of file
diff --git a/pkgs/by-name/ve/vector-blf/package.nix b/pkgs/by-name/ve/vector-blf/package.nix
new file mode 100644
index 000000000000..88753d8752ea
--- /dev/null
+++ b/pkgs/by-name/ve/vector-blf/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  zlib,
+  boost,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vector-blf";
+  version = "2.4.2";
+
+  src = fetchFromGitHub {
+    owner = "Technica-Engineering";
+    repo = "vector_blf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KtAvSkDs8/ZvZ9r0EjQIstMa4RHOdKDDE+ia4hGP8aA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    zlib
+  ];
+
+  checkInputs = [
+    boost
+  ];
+
+  patches = [
+    ./001-fix-cstdint-include.patch
+    ./002-fix-pkg-config-file.patch
+    ./003-fix-boost-cmake.patch
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "OPTION_RUN_DOXYGEN" false)
+    (lib.cmakeBool "OPTION_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  doCheck = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "Library to access Binary Log File (BLF) files";
+    homepage = "https://github.com/Technica-Engineering/vector_blf";
+    changelog = "https://github.com/Technica-Engineering/vector_blf/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      AhmedAmr
+    ];
+    teams = with lib.teams; [ ngi ];
+    platforms = lib.platforms.all;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
