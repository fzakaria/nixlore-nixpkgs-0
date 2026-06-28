From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] liblsl: add pkg-config build logic
Date: Sun, 28 Jun 2026 07:14:06 +0000
Message-ID: <536218.patch.b91b1a68fef1@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218/commits/b91b1a68fef107146cec81a7d0727d30846b265e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblsl/0001-pkg-config.patch | 51 ++++++++++++++++++++
 pkgs/by-name/li/liblsl/package.nix           |  9 ++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/li/liblsl/0001-pkg-config.patch

diff --git a/pkgs/by-name/li/liblsl/0001-pkg-config.patch b/pkgs/by-name/li/liblsl/0001-pkg-config.patch
new file mode 100644
index 000000000000..7fd7f12e6307
--- /dev/null
+++ b/pkgs/by-name/li/liblsl/0001-pkg-config.patch
@@ -0,0 +1,51 @@
+From da435e3db6033e2bff2388e3d35ea48b029e9ebd Mon Sep 17 00:00:00 2001
+From: Gavin John <gavinnjohn@gmail.com>
+Date: Sat, 27 Jun 2026 16:00:57 -0400
+Subject: [PATCH] feat: add pkg-config support
+
+---
+ cmake/Installation.cmake | 14 ++++++++++++++
+ lsl.pc.in                |  9 +++++++++
+ 2 files changed, 23 insertions(+)
+ create mode 100644 lsl.pc.in
+
+diff --git a/cmake/Installation.cmake b/cmake/Installation.cmake
+index 4114d29a..4ed7d6e6 100644
+--- a/cmake/Installation.cmake
++++ b/cmake/Installation.cmake
+@@ -83,6 +83,20 @@ install(
+     DESTINATION ${LSL_CONFIG_INSTALL_DIR}
+ )
+ 
++# Generate pkg-config file
++if(LSL_UNIXFOLDERS AND NOT LSL_FRAMEWORK)
++    configure_file(
++        ${CMAKE_CURRENT_SOURCE_DIR}/lsl.pc.in
++        ${CMAKE_CURRENT_BINARY_DIR}/lsl.pc
++        @ONLY
++    )
++    install(
++        FILES ${CMAKE_CURRENT_BINARY_DIR}/lsl.pc
++        COMPONENT liblsl
++        DESTINATION ${CMAKE_INSTALL_LIBDIR}/pkgconfig
++    )
++endif()
++
+ if(APPLE AND LSL_FRAMEWORK AND NOT IOS)
+     # Create symlinks for the framework. The variables we want to use to identify the symlink locations
+     #  are not available at install time. Instead, we create a script during configuration time that will
+diff --git a/lsl.pc.in b/lsl.pc.in
+new file mode 100644
+index 00000000..49f90967
+--- /dev/null
++++ b/lsl.pc.in
+@@ -0,0 +1,9 @@
++prefix=@CMAKE_INSTALL_PREFIX@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
++
++Name: liblsl
++Description: @PROJECT_DESCRIPTION@
++Version: @PROJECT_VERSION@
++Libs: -L${libdir} -llsl
++Cflags: -I${includedir}
diff --git a/pkgs/by-name/li/liblsl/package.nix b/pkgs/by-name/li/liblsl/package.nix
index 2fd94f892569..84bef0f4619e 100644
--- a/pkgs/by-name/li/liblsl/package.nix
+++ b/pkgs/by-name/li/liblsl/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   runCommand,
   lib,
+  testers,
   fetchFromGitHub,
   boost,
   catch2_3,
@@ -21,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hYG+sWnvY6NcapT3d+Kdf5nAXUBoDbiJRTGs/3sJV2k=";
   };
 
+  patches = [
+    ./0001-pkg-config.patch
+  ];
+
   __structuredAttrs = true;
   strictDeps = true;
   separateDebugInfo = true;
@@ -49,6 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
       # exported = runCommand "lsl_test_exported" {
       #   nativeBuildInputs = [ finalAttrs.finalPackage ];
       # } "lsl_test_exported && touch $out";
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
       internal = runCommand "lsl_test_internal" {
         nativeBuildInputs = [ finalAttrs.finalPackage ];
       } "lsl_test_internal && touch $out";
@@ -63,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/sccn/liblsl";
     changelog = "https://github.com/sccn/liblsl/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
+    pkgConfigModules = [ "lsl" ];
     maintainers = with lib.maintainers; [
       abcsds
       pandapip1
