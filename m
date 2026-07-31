From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ilo: init at 2.0.2
Date: Fri, 31 Jul 2026 14:33:01 +0000
Message-ID: <547782.patch.c4787fe946ee@nixpkgs.nixlore.dev>
In-Reply-To: <547782@nixpkgs.nixlore.dev>
References: <547782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547782/commits/c4787fe946ee1d251dd5b496c8f261ff8ae77f3b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/ilo/install-doc.patch | 35 +++++++++++
 pkgs/by-name/il/ilo/package.nix       | 88 +++++++++++++++++++++++++++
 pkgs/by-name/il/ilo/pkg-config.patch  | 23 +++++++
 3 files changed, 146 insertions(+)
 create mode 100644 pkgs/by-name/il/ilo/install-doc.patch
 create mode 100644 pkgs/by-name/il/ilo/package.nix
 create mode 100644 pkgs/by-name/il/ilo/pkg-config.patch

diff --git a/pkgs/by-name/il/ilo/install-doc.patch b/pkgs/by-name/il/ilo/install-doc.patch
new file mode 100644
index 000000000000..a0dd8994fed0
--- /dev/null
+++ b/pkgs/by-name/il/ilo/install-doc.patch
@@ -0,0 +1,35 @@
+From 6b8302213d37c84a7d4d036c733f68116d738189 Mon Sep 17 00:00:00 2001
+From: jopejoe1 <jopejoe1@missing.ninja>
+Date: Fri, 31 Jul 2026 09:39:27 +0200
+Subject: [PATCH] Install documentation
+
+This makes it so that documentation can be easly installed by distors
+---
+ doc/CMakeLists.txt | 14 ++++++++++++++
+ 1 file changed, 14 insertions(+)
+
+diff --git a/doc/CMakeLists.txt b/doc/CMakeLists.txt
+index a74cfd8..e886a7e 100644
+--- a/doc/CMakeLists.txt
++++ b/doc/CMakeLists.txt
+@@ -38,6 +38,20 @@ if(DOXYGEN_FOUND)
+     VERBATIM
+     DEPENDS ${PROJECT_NAME}_doc
+   )
++
++  include(GNUInstallDirs)
++
++  install(
++    DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/doc/html/
++    DESTINATION ${CMAKE_INSTALL_DOCDIR}
++    OPTIONAL
++  )
++
++  install(
++    FILES ${CMAKE_CURRENT_BINARY_DIR}/doc/latex/refman.pdf
++    DESTINATION ${CMAKE_INSTALL_DOCDIR}
++    OPTIONAL
++  )
+ else()
+   message("Doxygen need to be installed to generate the doxygen documentation")
+ endif()
diff --git a/pkgs/by-name/il/ilo/package.nix b/pkgs/by-name/il/ilo/package.nix
new file mode 100644
index 000000000000..500ab580ab5a
--- /dev/null
+++ b/pkgs/by-name/il/ilo/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  testers,
+  gitUpdater,
+  doxygen,
+  texliveBasic,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ilo";
+  version = "2.0.2";
+
+  src = fetchFromGitHub {
+    owner = "Fraunhofer-IIS";
+    repo = "ilo";
+    tag = "r${finalAttrs.version}";
+    hash = "sha256-az7fnZG8js+vGVtECcwcHu2JuvME1vJoQlKbkAwgO9w=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patches = [
+    # https://github.com/Fraunhofer-IIS/ilo/pull/2
+    ./pkg-config.patch
+    # https://github.com/Fraunhofer-IIS/ilo/pull/1
+    ./install-doc.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    writableTmpDirAsHomeHook
+    (texliveBasic.withPackages (ps: [
+      ps.float
+      ps.varwidth
+      ps.xcolor
+      ps.xltabular
+      ps.ltablex
+      ps.tabularray
+      ps.ninecolors
+      ps.fancyvrb
+      ps.multirow
+      ps.hanging
+      ps.adjustbox
+      ps.stackengine
+      ps.enumitem
+      ps.alphalph
+      ps.ulem
+      ps.wasysym
+      ps.changepage
+      ps.tocloft
+      ps.newunicodechar
+      ps.caption
+      ps.etoc
+      ps.helvetic
+      ps.wasy
+      ps.courier
+    ]))
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ilo_BUILD_DOC" true)
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    updateScript = gitUpdater { rev-prefix = "r"; };
+  };
+
+  meta = {
+    description = "Collection of helpful datatypes and algorithms for MPEG-H software";
+    homepage = "https://github.com/Fraunhofer-IIS/ilo";
+    license = lib.licenses.fraunhofer-fdk;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+    pkgConfigModules = [ "ilo" ];
+  };
+})
diff --git a/pkgs/by-name/il/ilo/pkg-config.patch b/pkgs/by-name/il/ilo/pkg-config.patch
new file mode 100644
index 000000000000..b283a6fe8b4a
--- /dev/null
+++ b/pkgs/by-name/il/ilo/pkg-config.patch
@@ -0,0 +1,23 @@
+From 13d48426fbcfc94e7e87f3127d925abc37307a63 Mon Sep 17 00:00:00 2001
+From: jopejoe1 <jopejoe1@missing.ninja>
+Date: Fri, 31 Jul 2026 09:03:17 +0200
+Subject: [PATCH] fix pkgconfig generation when install dirs are absolute paths
+
+This makes the .pc files work correctly on destibutions like NixOS and GUIX
+---
+ ilo.pc.in | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/ilo.pc.in b/ilo.pc.in
+index 752c038..4c0f4ee 100644
+--- a/ilo.pc.in
++++ b/ilo.pc.in
+@@ -1,6 +1,6 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+ 
+ Name: @PROJECT_NAME@
+ Description: @PROJECT_DESCRIPTION@
