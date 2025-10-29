From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] yacas: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:12:00 +0000
Message-ID: <456661.patch.dc02c820cf4e@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/dc02c820cf4e705176d5d1aefa75bd6dc6438a34
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/yacas/default.nix            | 90 -------------------
 .../math/yacas/jsoncpp-fix-include.patch      | 63 -------------
 .../ya/yacas/jsoncpp-fix-include.patch        | 63 +++++++++++++
 pkgs/by-name/ya/yacas/package.nix             | 88 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 151 insertions(+), 155 deletions(-)
 delete mode 100644 pkgs/applications/science/math/yacas/default.nix
 delete mode 100644 pkgs/applications/science/math/yacas/jsoncpp-fix-include.patch
 create mode 100644 pkgs/by-name/ya/yacas/jsoncpp-fix-include.patch
 create mode 100644 pkgs/by-name/ya/yacas/package.nix

diff --git a/pkgs/applications/science/math/yacas/default.nix b/pkgs/applications/science/math/yacas/default.nix
deleted file mode 100644
index d028f3fc93df..000000000000
--- a/pkgs/applications/science/math/yacas/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  perl,
-  enableGui ? false,
-  qtbase,
-  wrapQtAppsHook,
-  qtwebengine,
-  enableJupyter ? true,
-  boost,
-  jsoncpp,
-  openssl,
-  zmqpp,
-  enableJava ? false,
-  openjdk,
-  gtest,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "yacas";
-  version = "1.9.1";
-
-  src = fetchFromGitHub {
-    owner = "grzegorzmazur";
-    repo = "yacas";
-    rev = "v${version}";
-    sha256 = "0dqgqvsb6ggr8jb3ngf0jwfkn6xwj2knhmvqyzx3amc74yd3ckqx";
-  };
-
-  hardeningDisable = [ "format" ];
-
-  cmakeFlags = [
-    "-DENABLE_CYACAS_GUI=${if enableGui then "ON" else "OFF"}"
-    "-DENABLE_CYACAS_KERNEL=${if enableJupyter then "ON" else "OFF"}"
-    "-DENABLE_JYACAS=${if enableJava then "ON" else "OFF"}"
-    "-DENABLE_CYACAS_UNIT_TESTS=ON"
-  ];
-  patches = [
-    # upstream issue: https://github.com/grzegorzmazur/yacas/issues/340
-    # Upstream patch which doesn't apply on 1.9.1 is:
-    # https://github.com/grzegorzmazur/yacas/pull/342
-    ./jsoncpp-fix-include.patch
-    # Fixes testing - https://github.com/grzegorzmazur/yacas/issues/339
-    # PR: https://github.com/grzegorzmazur/yacas/pull/343
-    (fetchpatch {
-      url = "https://github.com/grzegorzmazur/yacas/commit/8bc22d517ecfdde3ac94800dc8506f5405564d48.patch";
-      sha256 = "sha256-aPO5T8iYNkGtF8j12YxNJyUPJJPKrXje1DmfCPt317A=";
-    })
-  ];
-  preCheck = ''
-    patchShebangs ../tests/test-yacas
-  '';
-  nativeCheckInputs = [
-    gtest
-  ];
-  doCheck = true;
-
-  nativeBuildInputs = [
-    cmake
-    # Perl is only for the documentation
-    perl
-  ]
-  ++ lib.optionals enableJava [
-    openjdk
-  ];
-  buildInputs = [
-  ]
-  ++ lib.optionals enableGui [
-    qtbase
-    wrapQtAppsHook
-    qtwebengine
-  ]
-  ++ lib.optionals enableJupyter [
-    boost
-    jsoncpp
-    openssl
-    zmqpp
-  ];
-
-  meta = {
-    description = "Easy to use, general purpose Computer Algebra System, optionally with GUI";
-    homepage = "http://www.yacas.org/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = with lib.platforms; linux;
-  };
-}
diff --git a/pkgs/applications/science/math/yacas/jsoncpp-fix-include.patch b/pkgs/applications/science/math/yacas/jsoncpp-fix-include.patch
deleted file mode 100644
index 8fe914e55be3..000000000000
--- a/pkgs/applications/science/math/yacas/jsoncpp-fix-include.patch
+++ /dev/null
@@ -1,63 +0,0 @@
-diff --git i/cyacas/yacas-kernel/CMakeLists.txt w/cyacas/yacas-kernel/CMakeLists.txt
-index fe1600aa..dcc329f8 100644
---- i/cyacas/yacas-kernel/CMakeLists.txt
-+++ w/cyacas/yacas-kernel/CMakeLists.txt
-@@ -22,8 +22,9 @@ find_library (ZEROMQ_LIBRARY NAMES zmq)
- find_path (ZMQPP_INCLUDE_DIR zmqpp.hpp)
- find_library (ZMQPP_LIBRARY NAMES zmqpp)
- 
--find_path (JSONCPP_INCLUDE_DIR json.h)
--find_library (JSONCPP_LIBRARY NAMES jsoncpp)
-+# https://github.com/open-source-parsers/jsoncpp/wiki/Building#another-approach-for-cmake
-+find_package(jsoncpp REQUIRED)
-+get_target_property(JSON_INC_PATH jsoncpp_lib INTERFACE_INCLUDE_DIRECTORIES)
- 
- find_package (OpenSSL)
- find_package (Boost REQUIRED date_time filesystem)
-@@ -31,6 +32,6 @@ find_package (Boost REQUIRED date_time filesystem)
- include_directories (include)
- 
- add_executable (yacas-kernel src/main.cpp src/yacas_kernel.cpp src/yacas_engine.cpp src/hmac_sha256.cpp src/base64.cpp)
--target_link_libraries (yacas-kernel libyacas ${ZMQPP_LIBRARY} ${ZEROMQ_LIBRARY} ${JSONCPP_LIBRARY} ${OPENSSL_CRYPTO_LIBRARY} ${Boost_LIBRARIES} pthread ${CMAKE_DL_LIBS})
-+target_link_libraries (yacas-kernel libyacas ${ZMQPP_LIBRARY} ${ZEROMQ_LIBRARY} jsoncpp_lib ${OPENSSL_CRYPTO_LIBRARY} ${Boost_LIBRARIES} pthread ${CMAKE_DL_LIBS})
- 
- install (TARGETS yacas-kernel DESTINATION ${CMAKE_INSTALL_BINDIR})
-diff --git i/cyacas/yacas-kernel/include/yacas_kernel.hpp w/cyacas/yacas-kernel/include/yacas_kernel.hpp
-index 91d36ac0..d12f905c 100644
---- i/cyacas/yacas-kernel/include/yacas_kernel.hpp
-+++ w/cyacas/yacas-kernel/include/yacas_kernel.hpp
-@@ -29,7 +29,7 @@
- #include "yacas_engine.hpp"
- 
- #include <boost/uuid/random_generator.hpp>
--#include <jsoncpp/json/json.h>
-+#include <json/json.h>
- #include <zmqpp/zmqpp.hpp>
- 
- #include <map>
-diff --git i/cyacas/yacas-kernel/src/main.cpp w/cyacas/yacas-kernel/src/main.cpp
-index c31f17f2..832e9128 100644
---- i/cyacas/yacas-kernel/src/main.cpp
-+++ w/cyacas/yacas-kernel/src/main.cpp
-@@ -24,7 +24,7 @@
- 
- #include "yacas_kernel.hpp"
- 
--#include <jsoncpp/json/json.h>
-+#include <json/json.h>
- 
- #include <boost/dll/runtime_symbol_info.hpp>
- 
-diff --git i/cyacas/yacas-kernel/src/yacas_engine.cpp w/cyacas/yacas-kernel/src/yacas_engine.cpp
-index 6ed60ca3..18e9b3fd 100644
---- i/cyacas/yacas-kernel/src/yacas_engine.cpp
-+++ w/cyacas/yacas-kernel/src/yacas_engine.cpp
-@@ -22,7 +22,7 @@
-  * Created on November 7, 2015, 12:52 PM
-  */
- 
--#include <jsoncpp/json/writer.h>
-+#include <json/writer.h>
- 
- #include "yacas_engine.hpp"
- 
diff --git a/pkgs/by-name/ya/yacas/jsoncpp-fix-include.patch b/pkgs/by-name/ya/yacas/jsoncpp-fix-include.patch
new file mode 100644
index 000000000000..8fe914e55be3
--- /dev/null
+++ b/pkgs/by-name/ya/yacas/jsoncpp-fix-include.patch
@@ -0,0 +1,63 @@
+diff --git i/cyacas/yacas-kernel/CMakeLists.txt w/cyacas/yacas-kernel/CMakeLists.txt
+index fe1600aa..dcc329f8 100644
+--- i/cyacas/yacas-kernel/CMakeLists.txt
++++ w/cyacas/yacas-kernel/CMakeLists.txt
+@@ -22,8 +22,9 @@ find_library (ZEROMQ_LIBRARY NAMES zmq)
+ find_path (ZMQPP_INCLUDE_DIR zmqpp.hpp)
+ find_library (ZMQPP_LIBRARY NAMES zmqpp)
+ 
+-find_path (JSONCPP_INCLUDE_DIR json.h)
+-find_library (JSONCPP_LIBRARY NAMES jsoncpp)
++# https://github.com/open-source-parsers/jsoncpp/wiki/Building#another-approach-for-cmake
++find_package(jsoncpp REQUIRED)
++get_target_property(JSON_INC_PATH jsoncpp_lib INTERFACE_INCLUDE_DIRECTORIES)
+ 
+ find_package (OpenSSL)
+ find_package (Boost REQUIRED date_time filesystem)
+@@ -31,6 +32,6 @@ find_package (Boost REQUIRED date_time filesystem)
+ include_directories (include)
+ 
+ add_executable (yacas-kernel src/main.cpp src/yacas_kernel.cpp src/yacas_engine.cpp src/hmac_sha256.cpp src/base64.cpp)
+-target_link_libraries (yacas-kernel libyacas ${ZMQPP_LIBRARY} ${ZEROMQ_LIBRARY} ${JSONCPP_LIBRARY} ${OPENSSL_CRYPTO_LIBRARY} ${Boost_LIBRARIES} pthread ${CMAKE_DL_LIBS})
++target_link_libraries (yacas-kernel libyacas ${ZMQPP_LIBRARY} ${ZEROMQ_LIBRARY} jsoncpp_lib ${OPENSSL_CRYPTO_LIBRARY} ${Boost_LIBRARIES} pthread ${CMAKE_DL_LIBS})
+ 
+ install (TARGETS yacas-kernel DESTINATION ${CMAKE_INSTALL_BINDIR})
+diff --git i/cyacas/yacas-kernel/include/yacas_kernel.hpp w/cyacas/yacas-kernel/include/yacas_kernel.hpp
+index 91d36ac0..d12f905c 100644
+--- i/cyacas/yacas-kernel/include/yacas_kernel.hpp
++++ w/cyacas/yacas-kernel/include/yacas_kernel.hpp
+@@ -29,7 +29,7 @@
+ #include "yacas_engine.hpp"
+ 
+ #include <boost/uuid/random_generator.hpp>
+-#include <jsoncpp/json/json.h>
++#include <json/json.h>
+ #include <zmqpp/zmqpp.hpp>
+ 
+ #include <map>
+diff --git i/cyacas/yacas-kernel/src/main.cpp w/cyacas/yacas-kernel/src/main.cpp
+index c31f17f2..832e9128 100644
+--- i/cyacas/yacas-kernel/src/main.cpp
++++ w/cyacas/yacas-kernel/src/main.cpp
+@@ -24,7 +24,7 @@
+ 
+ #include "yacas_kernel.hpp"
+ 
+-#include <jsoncpp/json/json.h>
++#include <json/json.h>
+ 
+ #include <boost/dll/runtime_symbol_info.hpp>
+ 
+diff --git i/cyacas/yacas-kernel/src/yacas_engine.cpp w/cyacas/yacas-kernel/src/yacas_engine.cpp
+index 6ed60ca3..18e9b3fd 100644
+--- i/cyacas/yacas-kernel/src/yacas_engine.cpp
++++ w/cyacas/yacas-kernel/src/yacas_engine.cpp
+@@ -22,7 +22,7 @@
+  * Created on November 7, 2015, 12:52 PM
+  */
+ 
+-#include <jsoncpp/json/writer.h>
++#include <json/writer.h>
+ 
+ #include "yacas_engine.hpp"
+ 
diff --git a/pkgs/by-name/ya/yacas/package.nix b/pkgs/by-name/ya/yacas/package.nix
new file mode 100644
index 000000000000..40a0784299a7
--- /dev/null
+++ b/pkgs/by-name/ya/yacas/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  perl,
+  enableGui ? false,
+  enableJupyter ? true,
+  boost,
+  jsoncpp,
+  openssl,
+  zmqpp,
+  enableJava ? false,
+  openjdk,
+  gtest,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "yacas";
+  version = "1.9.1";
+
+  src = fetchFromGitHub {
+    owner = "grzegorzmazur";
+    repo = "yacas";
+    rev = "v${version}";
+    sha256 = "0dqgqvsb6ggr8jb3ngf0jwfkn6xwj2knhmvqyzx3amc74yd3ckqx";
+  };
+
+  hardeningDisable = [ "format" ];
+
+  cmakeFlags = [
+    "-DENABLE_CYACAS_GUI=${if enableGui then "ON" else "OFF"}"
+    "-DENABLE_CYACAS_KERNEL=${if enableJupyter then "ON" else "OFF"}"
+    "-DENABLE_JYACAS=${if enableJava then "ON" else "OFF"}"
+    "-DENABLE_CYACAS_UNIT_TESTS=ON"
+  ];
+  patches = [
+    # upstream issue: https://github.com/grzegorzmazur/yacas/issues/340
+    # Upstream patch which doesn't apply on 1.9.1 is:
+    # https://github.com/grzegorzmazur/yacas/pull/342
+    ./jsoncpp-fix-include.patch
+    # Fixes testing - https://github.com/grzegorzmazur/yacas/issues/339
+    # PR: https://github.com/grzegorzmazur/yacas/pull/343
+    (fetchpatch {
+      url = "https://github.com/grzegorzmazur/yacas/commit/8bc22d517ecfdde3ac94800dc8506f5405564d48.patch";
+      sha256 = "sha256-aPO5T8iYNkGtF8j12YxNJyUPJJPKrXje1DmfCPt317A=";
+    })
+  ];
+  preCheck = ''
+    patchShebangs ../tests/test-yacas
+  '';
+  nativeCheckInputs = [
+    gtest
+  ];
+  doCheck = true;
+
+  nativeBuildInputs = [
+    cmake
+    # Perl is only for the documentation
+    perl
+  ]
+  ++ lib.optionals enableJava [
+    openjdk
+  ];
+  buildInputs = [
+  ]
+  ++ lib.optionals enableGui [
+    libsForQt5.qtbase
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qtwebengine
+  ]
+  ++ lib.optionals enableJupyter [
+    boost
+    jsoncpp
+    openssl
+    zmqpp
+  ];
+
+  meta = {
+    description = "Easy to use, general purpose Computer Algebra System, optionally with GUI";
+    homepage = "http://www.yacas.org/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = with lib.platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ff2d7f44708..7c8399ed26be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14001,8 +14001,6 @@ with pkgs;
     };
   };
 
-  yacas = libsForQt5.callPackage ../applications/science/math/yacas { };
-
   yacas-gui = yacas.override {
     enableGui = true;
     enableJupyter = false;
