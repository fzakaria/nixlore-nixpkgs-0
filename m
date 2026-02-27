From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xdna-driver: init at 2.21.75
Date: Fri, 27 Feb 2026 19:00:17 +0000
Message-ID: <494907.patch.b6d2ef3a431b@nixpkgs.nixlore.dev>
In-Reply-To: <494907@nixpkgs.nixlore.dev>
References: <494907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494907/commits/b6d2ef3a431bb59175ec420af7d29eca606d69ee
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdna-driver/package.nix       | 58 +++++++++++++++++++
 .../xd/xdna-driver/use_system_xrt.patch       | 36 ++++++++++++
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/xd/xdna-driver/package.nix
 create mode 100644 pkgs/by-name/xd/xdna-driver/use_system_xrt.patch

diff --git a/pkgs/by-name/xd/xdna-driver/package.nix b/pkgs/by-name/xd/xdna-driver/package.nix
new file mode 100644
index 000000000000..303f21d29ebb
--- /dev/null
+++ b/pkgs/by-name/xd/xdna-driver/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  xrt,
+  boost,
+  rapidjson,
+  libdrm,
+  elfutils,
+  libuuid,
+  libsystemtap,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xdna-driver";
+  version = "2.21.75";
+
+  src = fetchFromGitHub {
+    owner = "amd";
+    repo = "xdna-driver";
+    tag = finalAttrs.version;
+    hash = "sha256-pc9ou88iNAQpjcFvv9NluF8ag87v1KA/14bgfKWe0NE=";
+  };
+
+  patches = [ ./use_system_xrt.patch ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    xrt
+    boost
+    rapidjson
+    libdrm
+    elfutils
+    libuuid
+    libsystemtap
+  ];
+
+  cmakeFlags = [
+    # We have this in kernels we ship already
+    (lib.cmakeBool "SKIP_KMOD" true)
+    (lib.cmakeBool "XRT_UPSTREAM" true)
+    (lib.cmakeFeature "XRT_SOURCE_DIR" "${xrt.src}/src")
+  ];
+
+  meta = {
+    description = "XRT SHIM library for AMD XDNA";
+    homepage = "https://github.com/amd/xdna-driver";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/xd/xdna-driver/use_system_xrt.patch b/pkgs/by-name/xd/xdna-driver/use_system_xrt.patch
new file mode 100644
index 000000000000..1358dbc1552c
--- /dev/null
+++ b/pkgs/by-name/xd/xdna-driver/use_system_xrt.patch
@@ -0,0 +1,36 @@
+diff --git a/CMake/upstream.cmake b/CMake/upstream.cmake
+index 4fa5dc2..edbdbaa 100644
+--- a/CMake/upstream.cmake
++++ b/CMake/upstream.cmake
+@@ -7,5 +7,11 @@ endif()
+ # When building for upstream, only shim plugin library is built
+ # XRT is part of the upstreaming project and provides the headers
+ # and targets needed by xdna plugin
+-set(XRT_PLUGIN_VERSION_STRING ${XRT_VERSION_STRING})
++find_package(XRT REQUIRED)
++
++add_library(xrt_core ALIAS XRT::xrt_core)
++add_library(xrt_coreutil ALIAS XRT::xrt_coreutil)
++
++set(XRT_PLUGIN_VERSION_STRING ${XRT_VERSION})
++string(REGEX MATCH "^[0-9]+" XRT_SOVERSION "${XRT_PLUGIN_VERSION_STRING}")
+ add_subdirectory(src/shim)
+diff --git a/src/shim/CMakeLists.txt b/src/shim/CMakeLists.txt
+index 15a47b2..0d81d2e 100644
+--- a/src/shim/CMakeLists.txt
++++ b/src/shim/CMakeLists.txt
+@@ -63,12 +63,10 @@ target_link_options(${XDNA_TARGET} PRIVATE
+ 
+ # install components for packaging
+ install(TARGETS ${XDNA_TARGET}
+-  LIBRARY DESTINATION ${XDNA_PKG_LIB_DIR}
++  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
+   NAMELINK_SKIP
+   COMPONENT ${XDNA_COMPONENT}
+   )
+ 
+ # install components for testing
+-install(TARGETS ${XRT_CORE_TARGET} DESTINATION ${XDNA_BIN_DIR}/${XDNA_PKG_LIB_DIR})
+-install(TARGETS ${XRT_COREUTIL_TARGET} DESTINATION ${XDNA_BIN_DIR}/${XDNA_PKG_LIB_DIR})
+-install(TARGETS ${XDNA_TARGET} DESTINATION ${XDNA_BIN_DIR}/${XDNA_PKG_LIB_DIR})
++install(TARGETS ${XDNA_TARGET} DESTINATION ${CMAKE_INSTALL_LIBDIR})
