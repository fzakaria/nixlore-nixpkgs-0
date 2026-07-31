From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mpeghdec: init at 4.0.1
Date: Fri, 31 Jul 2026 14:33:03 +0000
Message-ID: <547782.patch.416daa9b53ee@nixpkgs.nixlore.dev>
In-Reply-To: <547782@nixpkgs.nixlore.dev>
References: <547782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547782/commits/416daa9b53ee8e6c86230f7de5fda3f9b34dc373
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpeghdec/install-bin.patch |  18 ++++
 pkgs/by-name/mp/mpeghdec/install-doc.patch |  23 +++++
 pkgs/by-name/mp/mpeghdec/package.nix       | 103 +++++++++++++++++++++
 pkgs/by-name/mp/mpeghdec/pkg-config.patch  |  13 +++
 4 files changed, 157 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpeghdec/install-bin.patch
 create mode 100644 pkgs/by-name/mp/mpeghdec/install-doc.patch
 create mode 100644 pkgs/by-name/mp/mpeghdec/package.nix
 create mode 100644 pkgs/by-name/mp/mpeghdec/pkg-config.patch

diff --git a/pkgs/by-name/mp/mpeghdec/install-bin.patch b/pkgs/by-name/mp/mpeghdec/install-bin.patch
new file mode 100644
index 000000000000..a76585e4122c
--- /dev/null
+++ b/pkgs/by-name/mp/mpeghdec/install-bin.patch
@@ -0,0 +1,18 @@
+diff --git a/demo/CMakeLists.txt b/demo/CMakeLists.txt
+index 5af09d86ae..971eee7774 100755
+--- a/demo/CMakeLists.txt
++++ b/demo/CMakeLists.txt
+@@ -20,6 +20,7 @@
+       "mpeghUiManager/mpeghUiManagerProcessor.h"
+     )
+   endif()
++  install(TARGETS mpeghDecoder RUNTIME)
+ endif()
+
+ if(${mpeghdec_BUILD_UIMANAGER})
+@@ -30,4 +31,5 @@
+     "mpeghUiManager/mpeghUiManagerProcessor.h"
+   )
+   target_link_libraries(mpeghUiManager mpeghdec mmtisobmff ilo)
++  install(TARGETS mpeghUiManager RUNTIME)
+ endif()
diff --git a/pkgs/by-name/mp/mpeghdec/install-doc.patch b/pkgs/by-name/mp/mpeghdec/install-doc.patch
new file mode 100644
index 000000000000..75401aec4760
--- /dev/null
+++ b/pkgs/by-name/mp/mpeghdec/install-doc.patch
@@ -0,0 +1,23 @@
+diff --git a/doc/CMakeLists.txt b/doc/CMakeLists.txt
+index eb60d2dc69..69d937b55f 100644
+--- a/doc/CMakeLists.txt
++++ b/doc/CMakeLists.txt
+@@ -41,6 +41,18 @@
+     VERBATIM
+     DEPENDS ${PROJECT_NAME}_doc
+   )
++
++  include(GNUInstallDirs)
++
++  install(
++    DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/doc/html/
++    DESTINATION ${CMAKE_INSTALL_DOCDIR}
++  )
++
++  install(
++    FILES ${CMAKE_CURRENT_BINARY_DIR}/doc/latex/refman.pdf
++    DESTINATION ${CMAKE_INSTALL_DOCDIR}
++  )
+ else()
+   message("Doxygen need to be installed to generate the doxygen documentation")
+ endif()
diff --git a/pkgs/by-name/mp/mpeghdec/package.nix b/pkgs/by-name/mp/mpeghdec/package.nix
new file mode 100644
index 000000000000..97e87d464459
--- /dev/null
+++ b/pkgs/by-name/mp/mpeghdec/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  testers,
+  gitUpdater,
+  cmake,
+  pkg-config,
+  doxygen,
+  writableTmpDirAsHomeHook,
+  texliveBasic,
+  ilo,
+  mmtisobmff,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mpeghdec";
+  version = "4.0.1";
+
+  src = fetchFromGitHub {
+    owner = "Fraunhofer-IIS";
+    repo = "mpeghdec";
+    tag = "r${finalAttrs.version}";
+    hash = "sha256-P+xPaigy9YkXCyk9iIMdJzkXVipUHM68cLr4nepb2yc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patches = [
+    # https://github.com/Fraunhofer-IIS/mpeghdec/pull/19
+    ./pkg-config.patch
+    # https://github.com/Fraunhofer-IIS/mpeghdec/pull/20
+    ./install-doc.patch
+    # https://github.com/Fraunhofer-IIS/mpeghdec/pull/21
+    ./install-bin.patch
+  ];
+
+  buildInputs = [
+    ilo
+    mmtisobmff
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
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
+    (lib.cmakeBool "mpeghdec_BUILD_BINARIES" true)
+    (lib.cmakeBool "mpeghdec_BUILD_DOC" true)
+    (lib.cmakeBool "USE_PKGCONFIG_DEPS" true)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+    "bin"
+  ];
+
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    updateScript = gitUpdater { rev-prefix = "r"; };
+  };
+
+  meta = {
+    description = "C/C++ implementation of the MPEG-H Audio standard as defined in ISO/IEC 23008-3:2022";
+    homepage = "https://github.com/Fraunhofer-IIS/mpeghdec";
+    license = lib.licenses.fraunhofer-fdk;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+    pkgConfigModules = [ "mpeghdec" ];
+  };
+})
diff --git a/pkgs/by-name/mp/mpeghdec/pkg-config.patch b/pkgs/by-name/mp/mpeghdec/pkg-config.patch
new file mode 100644
index 000000000000..ae1130d6c82a
--- /dev/null
+++ b/pkgs/by-name/mp/mpeghdec/pkg-config.patch
@@ -0,0 +1,13 @@
+diff --git a/mpeghdec.pc.in b/mpeghdec.pc.in
+index 752c038bfd..4c0f4ee0fb 100644
+--- a/mpeghdec.pc.in
++++ b/mpeghdec.pc.in
+@@ -1,6 +1,6 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+
+ Name: @PROJECT_NAME@
+ Description: @PROJECT_DESCRIPTION@
