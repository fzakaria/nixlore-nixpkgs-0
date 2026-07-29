From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] uhd: 4.9.0.1 -> 4.10.0.0
Date: Wed, 29 Jul 2026 15:22:15 +0000
Message-ID: <547121.patch.78e33dfe5a60@nixpkgs.nixlore.dev>
In-Reply-To: <547121@nixpkgs.nixlore.dev>
References: <547121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547121/commits/78e33dfe5a605a5236e489f2be10a352ecf6c89d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://github.com/EttusResearch/uhd/releases/tag/v4.10.0.0
---
 .../uhd/downstream-pkgs-boost1.89-fix.patch   | 46 ++++++++++++++++++
 pkgs/by-name/uh/uhd/fix-pkg-config.patch      | 48 -------------------
 pkgs/by-name/uh/uhd/package.nix               | 34 ++++++-------
 3 files changed, 60 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/uh/uhd/downstream-pkgs-boost1.89-fix.patch
 delete mode 100644 pkgs/by-name/uh/uhd/fix-pkg-config.patch

diff --git a/pkgs/by-name/uh/uhd/downstream-pkgs-boost1.89-fix.patch b/pkgs/by-name/uh/uhd/downstream-pkgs-boost1.89-fix.patch
new file mode 100644
index 000000000000..51521067c170
--- /dev/null
+++ b/pkgs/by-name/uh/uhd/downstream-pkgs-boost1.89-fix.patch
@@ -0,0 +1,46 @@
+commit 57706d6f6c9117fbd919228a06365aa6a1999f8a
+Author: Doron Behar <doron.behar@gmail.com>
+Date:   Thu Jul 30 13:15:25 2026 +0300
+
+    cmake: Remove `Boost::system` from `UHDConfig.cmake` component list
+    
+    Boost.System has been header-only since Boost 1.69, and as of Boost 1.89
+    its CMake package config was removed entirely.[1]
+    
+    This makes the `find_dependency(Boost ... COMPONENTS ... system ...)`
+    call in the installed `UHDConfig.cmake` fail on any downstream project
+    that does `find_package(UHD)` while linked against `Boost >= 1.89`.
+    
+    Timeline of how this happened, for reference:
+    
+    - Up to and including v4.9.0.1, UHDConfig.cmake.in had no Boost
+      dependency check at all.
+    - ab724a30ec59219b6556a95a76247277aa90854f introduced the
+      `find_dependency(Boost ... COMPONENTS ... system ...)` call here, to
+      correctly declare Boost as a transitive dependency of the newly added
+      `UHD::uhd` imported target.
+    - c45c296d8fd8d23e1f8cf0b154c23556d90973b0 fixed UHD's own build to stop
+      requiring `Boost::system`, in response to it being dropped as of Boost
+      1.89. That commit did not touch `UHDConfig.cmake.in`, which had only
+      just gained its own separate `Boost::system` reference ten days
+      earlier via ab724a30ec59219b6556a95a76247277aa90854f, and so was
+      missed.
+    - `v4.10.0.0` ships with both commits, making it the first release where
+      `UHDConfig.cmake.in`'s Boost dependency check exists but still lists
+      `system`, breaking `find_package(UHD)` for any consumer linked against
+      Boost >= 1.89.
+    
+    [1]: https://github.com/boostorg/system/commit/7a495bb46d7ccd808e4be2a6589260839b0fd3a3
+
+diff --git a/host/cmake/Modules/UHDConfig.cmake.in b/host/cmake/Modules/UHDConfig.cmake.in
+index 85fc3e158..ac7417684 100644
+--- a/host/cmake/Modules/UHDConfig.cmake.in
++++ b/host/cmake/Modules/UHDConfig.cmake.in
+@@ -30,7 +30,6 @@ find_dependency(Boost ${UHD_BOOST_MIN_VERSION}
+   date_time
+   filesystem
+   program_options
+-  system
+   serialization
+   thread
+   unit_test_framework
diff --git a/pkgs/by-name/uh/uhd/fix-pkg-config.patch b/pkgs/by-name/uh/uhd/fix-pkg-config.patch
deleted file mode 100644
index 481de405f5e9..000000000000
--- a/pkgs/by-name/uh/uhd/fix-pkg-config.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From 32944bbdbf2c7611e72ec9828464978ca42824ce Mon Sep 17 00:00:00 2001
-From: Jakob Kukla <jakob.kukla@gmail.com>
-Date: Fri, 12 Sep 2025 10:31:22 +0000
-Subject: [PATCH] cmake: support absolute paths for install dirs in pkg-config
-
-The GNUInstallDirs module supports absolute paths for CMAKE_INSTALL_LIBDIR and CMAKE_INSTALL_INCLUDEDIR. Some package managers like Nix depend on this behaviour. See https://github.com/NixOS/nixpkgs/issues/144170 for the nixpkgs tracking issue.
----
- host/CMakeLists.txt | 12 ++++++++++++
- host/uhd.pc.in      |  4 ++--
- 2 files changed, 14 insertions(+), 2 deletions(-)
-
-diff --git a/host/CMakeLists.txt b/host/CMakeLists.txt
-index 3e93ea1f0c..4cd0afad9d 100644
---- a/host/CMakeLists.txt
-+++ b/host/CMakeLists.txt
-@@ -559,6 +559,18 @@ if(CMAKE_CROSSCOMPILING)
-     set(UHD_PC_LIBS)
- endif(CMAKE_CROSSCOMPILING)
- 
-+# Support absolute paths for LIBDIR and INCLUDEDIR
-+if(IS_ABSOLUTE "${CMAKE_INSTALL_LIBDIR}")
-+    set(UHD_PC_LIBDIR "${CMAKE_INSTALL_LIBDIR}")
-+else()
-+    set(UHD_PC_LIBDIR "\${exec_prefix}/${CMAKE_INSTALL_LIBDIR}")
-+endif()
-+if(IS_ABSOLUTE "${CMAKE_INSTALL_INCLUDEDIR}")
-+    set(UHD_PC_INCLUDEDIR "${CMAKE_INSTALL_INCLUDEDIR}")
-+else()
-+    set(UHD_PC_INCLUDEDIR "\${prefix}/${CMAKE_INSTALL_INCLUDEDIR}")
-+endif()
-+
- configure_file(
-     ${CMAKE_CURRENT_SOURCE_DIR}/uhd.pc.in
-     ${CMAKE_CURRENT_BINARY_DIR}/uhd.pc
-diff --git a/host/uhd.pc.in b/host/uhd.pc.in
-index 4a5f67c969..f121e2fb70 100644
---- a/host/uhd.pc.in
-+++ b/host/uhd.pc.in
-@@ -1,7 +1,7 @@
- prefix=@CMAKE_INSTALL_PREFIX@
- exec_prefix=${prefix}
--libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
--includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
-+libdir=@UHD_PC_LIBDIR@
-+includedir=@UHD_PC_INCLUDEDIR@
- 
- Name: @CPACK_PACKAGE_NAME@
- Description: @CPACK_PACKAGE_DESCRIPTION_SUMMARY@
diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
index c1be7548187e..926622611cf2 100644
--- a/pkgs/by-name/uh/uhd/package.nix
+++ b/pkgs/by-name/uh/uhd/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  llvmPackages_20,
   fetchurl,
   fetchFromGitHub,
   cmake,
@@ -35,23 +34,15 @@
 
 let
   inherit (lib) optionals cmakeBool;
-  stdenv' = (
-    # Fix a compilation issue on Darwin, that upstream is aware of:
-    # https://github.com/EttusResearch/uhd/issues/881
-    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
-      llvmPackages_20.stdenv
-    else
-      stdenv
-  );
 in
 
-stdenv'.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "uhd";
   # NOTE: Use the following command to update the package, and the uhdImageSrc attribute:
   #
   #     nix-shell maintainers/scripts/update.nix --argstr package uhd --arg commit true
   #
-  version = "4.9.0.1";
+  version = "4.10.0.0";
 
   outputs = [
     "out"
@@ -64,15 +55,22 @@ stdenv'.mkDerivation (finalAttrs: {
     rev = "v${finalAttrs.version}";
     # The updateScript relies on the `src` using `hash`, and not `sha256. To
     # update the correct hash for the `src` vs the `uhdImagesSrc`
-    hash = "sha256-AOZYCmkgsM09YORW7dVsPAwecXNZQOxOscJnVOlMoP0=";
+    hash = "sha256-nqazjHfYIVbqFnfiHdkz1Glws4+t5rgWmojWbi0Ymk8=";
   };
   # Firmware images are downloaded (pre-built) from the respective release on Github
   uhdImagesSrc = fetchurl {
     url = "https://github.com/EttusResearch/uhd/releases/download/v${finalAttrs.version}/uhd-images_${finalAttrs.version}.tar.xz";
     # Please don't convert this to a hash, in base64, see comment near src's
     # hash.
-    sha256 = "15ahcxb7hsylvdzzv0q0shd3wqm7p2y4kzbqk85cvsxbdklxhsvn";
+    sha256 = "1pqx5ajg1z8jk1lfh44m58sqf6ypbvn9jm89walfc1h38q4ykj38";
   };
+
+  patches = [
+    # Fixes detection of uhd for packages that depend on uhd, see:
+    # https://github.com/EttusResearch/uhd/pull/939
+    ./downstream-pkgs-boost1.89-fix.patch
+  ];
+
   inherit (finalAttrs.finalPackage.passthru) pythonPath;
   passthru = {
     runtimePython = python3.withPackages (ps: finalAttrs.finalPackage.passthru.pythonPath);
@@ -156,7 +154,7 @@ stdenv'.mkDerivation (finalAttrs: {
     # ABI differences GCC 7.1
     # /nix/store/wd6r25miqbk9ia53pp669gn4wrg9n9cj-gcc-7.3.0/include/c++/7.3.0/bits/vector.tcc:394:7: note: parameter passing for argument of type 'std::vector<uhd::range_t>::iterator {aka __gnu_cxx::__normal_iterator<uhd::range_t*, std::vector<uhd::range_t> >}' changed in GCC 7.1
   ]
-  ++ optionals stdenv'.hostPlatform.isAarch32 [
+  ++ optionals stdenv.hostPlatform.isAarch32 [
     "-DCMAKE_CXX_FLAGS=-Wno-psabi"
   ];
 
@@ -184,12 +182,8 @@ stdenv'.mkDerivation (finalAttrs: {
       dpdk
     ];
 
-  patches = [
-    ./fix-pkg-config.patch
-  ];
-
   # many tests fails on darwin, according to ofborg
-  doCheck = !stdenv'.hostPlatform.isDarwin;
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   doInstallCheck = true;
 
@@ -200,7 +194,7 @@ stdenv'.mkDerivation (finalAttrs: {
     "installFirmware"
     "removeInstalledTests"
   ]
-  ++ optionals (enableUtils && stdenv'.hostPlatform.isLinux) [
+  ++ optionals (enableUtils && stdenv.hostPlatform.isLinux) [
     "moveUdevRules"
   ];
 
