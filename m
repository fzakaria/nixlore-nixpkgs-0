From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pothos: migrate to by-name
Date: Thu, 16 Apr 2026 14:05:16 +0000
Message-ID: <510598.patch.e6ddf4db3456@nixpkgs.nixlore.dev>
In-Reply-To: <510598@nixpkgs.nixlore.dev>
References: <510598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510598/commits/e6ddf4db3456eafdbb0e20a57180510f9b3f5a95
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/pothos/cstring.patch |  50 --------
 pkgs/applications/radio/pothos/default.nix   | 116 -------------------
 pkgs/applications/radio/pothos/spuce.patch   | 101 ----------------
 pkgs/by-name/po/pothos/cstring.patch         |  50 ++++++++
 pkgs/by-name/po/pothos/package.nix           | 113 ++++++++++++++++++
 pkgs/by-name/po/pothos/spuce.patch           | 101 ++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 -
 7 files changed, 264 insertions(+), 269 deletions(-)
 delete mode 100644 pkgs/applications/radio/pothos/cstring.patch
 delete mode 100644 pkgs/applications/radio/pothos/default.nix
 delete mode 100644 pkgs/applications/radio/pothos/spuce.patch
 create mode 100644 pkgs/by-name/po/pothos/cstring.patch
 create mode 100644 pkgs/by-name/po/pothos/package.nix
 create mode 100644 pkgs/by-name/po/pothos/spuce.patch

diff --git a/pkgs/applications/radio/pothos/cstring.patch b/pkgs/applications/radio/pothos/cstring.patch
deleted file mode 100644
index 4e8957c3f122..000000000000
--- a/pkgs/applications/radio/pothos/cstring.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-Submodule blocks contains modified content
-diff --git a/blocks/file/BinaryFileSink.cpp b/blocks/file/BinaryFileSink.cpp
-index 31c9a41..0083b0d 100644
---- a/blocks/file/BinaryFileSink.cpp
-+++ b/blocks/file/BinaryFileSink.cpp
-@@ -13,6 +13,7 @@
- #endif //_MSC_VER
- #include <stdio.h>
- #include <cerrno>
-+#include <cstring>
-
- #ifndef O_BINARY
- #define O_BINARY 0
-diff --git a/blocks/file/BinaryFileSource.cpp b/blocks/file/BinaryFileSource.cpp
-index 0151231..379d383 100644
---- a/blocks/file/BinaryFileSource.cpp
-+++ b/blocks/file/BinaryFileSource.cpp
-@@ -13,6 +13,7 @@
- #endif //_MSC_VER
- #include <stdio.h>
- #include <cerrno>
-+#include <cstring>
-
- #ifndef O_BINARY
- #define O_BINARY 0
-diff --git a/blocks/file/TextFileSink.cpp b/blocks/file/TextFileSink.cpp
-index b4b2f08..2be66e2 100644
---- a/blocks/file/TextFileSink.cpp
-+++ b/blocks/file/TextFileSink.cpp
-@@ -6,6 +6,7 @@
- #include <complex>
- #include <fstream>
- #include <cerrno>
-+#include <cstring>
-
- /***********************************************************************
-  * |PothosDoc Text File Sink
-Submodule soapy contains modified content
-diff --git a/soapy/DemoController.cpp b/soapy/DemoController.cpp
-index 4ce8ead..9a4e742 100644
---- a/soapy/DemoController.cpp
-+++ b/soapy/DemoController.cpp
-@@ -6,6 +6,7 @@
- #include <iostream>
- #include <chrono>
- #include <algorithm> //min/max
-+#include <cstring>
-
- /***********************************************************************
-  * |PothosDoc SDR Demo Controller
diff --git a/pkgs/applications/radio/pothos/default.nix b/pkgs/applications/radio/pothos/default.nix
deleted file mode 100644
index 005f44c14a6a..000000000000
--- a/pkgs/applications/radio/pothos/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  doxygen,
-  wrapQtAppsHook,
-  pcre,
-  poco,
-  qtbase,
-  qtsvg,
-  qwt6_1,
-  nlohmann_json,
-  soapysdr-with-plugins,
-  portaudio,
-  alsa-lib,
-  muparserx,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pothos";
-  version = "0.7.1";
-
-  src = fetchFromGitHub {
-    owner = "pothosware";
-    repo = "PothosCore";
-    rev = "pothos-${version}";
-    sha256 = "038c3ipvf4sgj0zhm3vcj07ymsva4ds6v89y43f5d3p4n8zc2rsg";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # spuce's CMakeLists.txt uses QT5_USE_Modules, which does not seem to work on Nix
-    ./spuce.patch
-    # Poco had some breaking API changes in 1.12
-    (fetchpatch {
-      name = "poco-1.12-compat.patch";
-      url = "https://github.com/pothosware/PothosCore/commit/092d1209b0fd0aa8a1733706c994fa95e66fd017.patch";
-      hash = "sha256-bZXG8kD4+1LgDV8viZrJ/DMjg8UvW7b5keJQDXurfkA=";
-    })
-    # various source files are missing imports of <cstring>
-    # https://github.com/pothosware/PothosBlocks/issues/80
-    ./cstring.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8.9)" "cmake_minimum_required(VERSION 3.10)"
-    substituteInPlace spuce/{,spuce}/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
-
-    substituteInPlace spuce/qt_{fir,iir,other,window}/CMakeLists.txt \
-      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
-
-    substituteInPlace {audio,blocks,comms,flow,plotters,python,soapy,widgets}/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8.9)" "cmake_minimum_required(VERSION 3.10)"
-
-  '';
-
-  # poco 1.14 requires c++17
-  env.NIX_CFLAGS_COMPILE = toString [ "-std=gnu++17" ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    doxygen
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    pcre
-    poco
-    qtbase
-    qtsvg
-    qwt6_1
-    nlohmann_json
-    soapysdr-with-plugins
-    portaudio
-    alsa-lib
-    muparserx
-    python3
-  ];
-
-  postInstall = ''
-    install -Dm644 $out/share/Pothos/Desktop/pothos-flow.desktop $out/share/applications/pothos-flow.desktop
-    install -Dm644 $out/share/Pothos/Desktop/pothos-flow-16.png $out/share/icons/hicolor/16x16/apps/pothos-flow.png
-    install -Dm644 $out/share/Pothos/Desktop/pothos-flow-22.png $out/share/icons/hicolor/22x22/apps/pothos-flow.png
-    install -Dm644 $out/share/Pothos/Desktop/pothos-flow-32.png $out/share/icons/hicolor/32x32/apps/pothos-flow.png
-    install -Dm644 $out/share/Pothos/Desktop/pothos-flow-48.png $out/share/icons/hicolor/48x48/apps/pothos-flow.png
-    install -Dm644 $out/share/Pothos/Desktop/pothos-flow-64.png $out/share/icons/hicolor/64x64/apps/pothos-flow.png
-    install -Dm644 $out/share/Pothos/Desktop/pothos-flow-128.png $out/share/icons/hicolor/128x128/apps/pothos-flow.png
-    install -Dm644 $out/share/Pothos/Desktop/pothos-flow.xml $out/share/mime/application/pothos-flow.xml
-    rm -r $out/share/Pothos/Desktop
-  '';
-
-  dontWrapQtApps = true;
-  preFixup = ''
-    # PothosUtil does not need to be wrapped
-    wrapQtApp $out/bin/PothosFlow
-    wrapQtApp $out/bin/spuce_fir_plot
-    wrapQtApp $out/bin/spuce_iir_plot
-    wrapQtApp $out/bin/spuce_other_plot
-    wrapQtApp $out/bin/spuce_window_plot
-  '';
-
-  meta = {
-    description = "Pothos data-flow framework";
-    homepage = "https://github.com/pothosware/PothosCore/wiki";
-    license = lib.licenses.boost;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/radio/pothos/spuce.patch b/pkgs/applications/radio/pothos/spuce.patch
deleted file mode 100644
index ed0377540a8a..000000000000
--- a/pkgs/applications/radio/pothos/spuce.patch
+++ /dev/null
@@ -1,101 +0,0 @@
-diff --git a/spuce/qt_fir/CMakeLists.txt b/spuce/qt_fir/CMakeLists.txt
-index fa2e580..e32113c 100644
---- a/spuce/qt_fir/CMakeLists.txt
-+++ b/spuce/qt_fir/CMakeLists.txt
-@@ -6,7 +6,7 @@ Message("Project spuce fir_plot")
- set(CMAKE_INCLUDE_CURRENT_DIR ON)
- set(CMAKE_AUTOMOC ON)
- 
--FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets)
-+FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets PrintSupport)
- 
- set(SOURCES
- 	make_filter.cpp 
-@@ -27,11 +27,7 @@ set_property(TARGET spuce_fir PROPERTY POSITION_INDEPENDENT_CODE TRUE)
- set_property(TARGET spuce_fir_plot PROPERTY POSITION_INDEPENDENT_CODE TRUE)
- set_property(TARGET spuce_fir_plot PROPERTY CXX_STANDARD 11)
- 
--TARGET_LINK_LIBRARIES(spuce_fir_plot spuce_fir ${QT_LIBRARIES} spuce)
--QT5_USE_Modules(spuce_fir_plot Gui)
--QT5_USE_Modules(spuce_fir_plot Core)
--QT5_USE_Modules(spuce_fir_plot Widgets)
--QT5_USE_Modules(spuce_fir_plot PrintSupport)
-+TARGET_LINK_LIBRARIES(spuce_fir_plot spuce_fir ${QT_LIBRARIES} spuce Qt::Gui Qt::Core Qt::Widgets Qt::PrintSupport)
- 
- INSTALL(TARGETS spuce_fir_plot DESTINATION bin)
- 
-diff --git a/spuce/qt_iir/CMakeLists.txt b/spuce/qt_iir/CMakeLists.txt
-index 4717226..debb5f9 100644
---- a/spuce/qt_iir/CMakeLists.txt
-+++ b/spuce/qt_iir/CMakeLists.txt
-@@ -6,7 +6,7 @@ Message("Project spuce iir_plot")
- set(CMAKE_INCLUDE_CURRENT_DIR ON)
- set(CMAKE_AUTOMOC ON)
- 
--FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets)
-+FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets PrintSupport)
- 
- set(SOURCES
- 	make_filter.cpp 	
-@@ -27,10 +27,6 @@ set_property(TARGET spuce_iir PROPERTY POSITION_INDEPENDENT_CODE TRUE)
- set_property(TARGET spuce_iir_plot PROPERTY CXX_STANDARD 11)
- set_property(TARGET spuce_iir_plot PROPERTY POSITION_INDEPENDENT_CODE TRUE)
- 
--TARGET_LINK_LIBRARIES(spuce_iir_plot spuce_iir ${QT_LIBRARIES} spuce)
--QT5_USE_Modules(spuce_iir_plot Gui)
--QT5_USE_Modules(spuce_iir_plot Core)
--QT5_USE_Modules(spuce_iir_plot Widgets)
--QT5_USE_Modules(spuce_iir_plot PrintSupport)
-+TARGET_LINK_LIBRARIES(spuce_iir_plot spuce_iir ${QT_LIBRARIES} spuce Qt::Gui Qt::Core Qt::Widgets Qt::PrintSupport)
- 
- INSTALL(TARGETS spuce_iir_plot DESTINATION bin)
-diff --git a/spuce/qt_other/CMakeLists.txt b/spuce/qt_other/CMakeLists.txt
-index 29c270d..e1ed778 100644
---- a/spuce/qt_other/CMakeLists.txt
-+++ b/spuce/qt_other/CMakeLists.txt
-@@ -6,7 +6,7 @@ Message("Project spuce window_plot")
- set(CMAKE_INCLUDE_CURRENT_DIR ON)
- set(CMAKE_AUTOMOC ON)
- 
--FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets)
-+FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets PrintSupport)
- 
- set(SOURCES	make_filter.cpp)
- ADD_LIBRARY(spuce_other STATIC ${SOURCES})
-@@ -23,10 +23,6 @@ ADD_EXECUTABLE(spuce_other_plot ${other_plot_SOURCES} ${other_plot_HEADERS_MOC})
- set_property(TARGET spuce_other_plot PROPERTY CXX_STANDARD 11)
- set_property(TARGET spuce_other_plot PROPERTY POSITION_INDEPENDENT_CODE TRUE)
- 
--TARGET_LINK_LIBRARIES(spuce_other_plot spuce_other ${QT_LIBRARIES} spuce)
--QT5_USE_Modules(spuce_other_plot Gui)
--QT5_USE_Modules(spuce_other_plot Core)
--QT5_USE_Modules(spuce_other_plot Widgets)
--QT5_USE_Modules(spuce_other_plot PrintSupport)
-+TARGET_LINK_LIBRARIES(spuce_other_plot spuce_other ${QT_LIBRARIES} spuce Qt::Gui Qt::Core Qt::Widgets Qt::PrintSupport)
- 
- INSTALL(TARGETS spuce_other_plot DESTINATION bin)
-diff --git a/spuce/qt_window/CMakeLists.txt b/spuce/qt_window/CMakeLists.txt
-index e95c85b..4a77ab8 100644
---- a/spuce/qt_window/CMakeLists.txt
-+++ b/spuce/qt_window/CMakeLists.txt
-@@ -6,7 +6,7 @@ Message("Project spuce window_plot")
- set(CMAKE_INCLUDE_CURRENT_DIR ON)
- set(CMAKE_AUTOMOC ON)
- 
--FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets)
-+FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets PrintSupport)
- 
- set(SOURCES	make_filter.cpp)
- 
-@@ -25,10 +25,6 @@ set_property(TARGET spuce_window_plot PROPERTY CXX_STANDARD 11)
- set_property(TARGET spuce_win PROPERTY POSITION_INDEPENDENT_CODE TRUE)
- set_property(TARGET spuce_window_plot PROPERTY POSITION_INDEPENDENT_CODE TRUE)
- 
--TARGET_LINK_LIBRARIES(spuce_window_plot spuce_win ${QT_LIBRARIES} spuce)
--QT5_USE_Modules(spuce_window_plot Gui)
--QT5_USE_Modules(spuce_window_plot Core)
--QT5_USE_Modules(spuce_window_plot Widgets)
--QT5_USE_Modules(spuce_window_plot PrintSupport)
-+TARGET_LINK_LIBRARIES(spuce_window_plot spuce_win ${QT_LIBRARIES} spuce Qt::Gui Qt::Core Qt::Widgets Qt::PrintSupport)
- 
- INSTALL(TARGETS spuce_window_plot DESTINATION bin)
diff --git a/pkgs/by-name/po/pothos/cstring.patch b/pkgs/by-name/po/pothos/cstring.patch
new file mode 100644
index 000000000000..4e8957c3f122
--- /dev/null
+++ b/pkgs/by-name/po/pothos/cstring.patch
@@ -0,0 +1,50 @@
+Submodule blocks contains modified content
+diff --git a/blocks/file/BinaryFileSink.cpp b/blocks/file/BinaryFileSink.cpp
+index 31c9a41..0083b0d 100644
+--- a/blocks/file/BinaryFileSink.cpp
++++ b/blocks/file/BinaryFileSink.cpp
+@@ -13,6 +13,7 @@
+ #endif //_MSC_VER
+ #include <stdio.h>
+ #include <cerrno>
++#include <cstring>
+
+ #ifndef O_BINARY
+ #define O_BINARY 0
+diff --git a/blocks/file/BinaryFileSource.cpp b/blocks/file/BinaryFileSource.cpp
+index 0151231..379d383 100644
+--- a/blocks/file/BinaryFileSource.cpp
++++ b/blocks/file/BinaryFileSource.cpp
+@@ -13,6 +13,7 @@
+ #endif //_MSC_VER
+ #include <stdio.h>
+ #include <cerrno>
++#include <cstring>
+
+ #ifndef O_BINARY
+ #define O_BINARY 0
+diff --git a/blocks/file/TextFileSink.cpp b/blocks/file/TextFileSink.cpp
+index b4b2f08..2be66e2 100644
+--- a/blocks/file/TextFileSink.cpp
++++ b/blocks/file/TextFileSink.cpp
+@@ -6,6 +6,7 @@
+ #include <complex>
+ #include <fstream>
+ #include <cerrno>
++#include <cstring>
+
+ /***********************************************************************
+  * |PothosDoc Text File Sink
+Submodule soapy contains modified content
+diff --git a/soapy/DemoController.cpp b/soapy/DemoController.cpp
+index 4ce8ead..9a4e742 100644
+--- a/soapy/DemoController.cpp
++++ b/soapy/DemoController.cpp
+@@ -6,6 +6,7 @@
+ #include <iostream>
+ #include <chrono>
+ #include <algorithm> //min/max
++#include <cstring>
+
+ /***********************************************************************
+  * |PothosDoc SDR Demo Controller
diff --git a/pkgs/by-name/po/pothos/package.nix b/pkgs/by-name/po/pothos/package.nix
new file mode 100644
index 000000000000..f4a275e28d32
--- /dev/null
+++ b/pkgs/by-name/po/pothos/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  doxygen,
+  pcre,
+  poco,
+  libsForQt5,
+  nlohmann_json,
+  soapysdr-with-plugins,
+  portaudio,
+  alsa-lib,
+  muparserx,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pothos";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "pothosware";
+    repo = "PothosCore";
+    rev = "pothos-${finalAttrs.version}";
+    sha256 = "038c3ipvf4sgj0zhm3vcj07ymsva4ds6v89y43f5d3p4n8zc2rsg";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # spuce's CMakeLists.txt uses QT5_USE_Modules, which does not seem to work on Nix
+    ./spuce.patch
+    # Poco had some breaking API changes in 1.12
+    (fetchpatch {
+      name = "poco-1.12-compat.patch";
+      url = "https://github.com/pothosware/PothosCore/commit/092d1209b0fd0aa8a1733706c994fa95e66fd017.patch";
+      hash = "sha256-bZXG8kD4+1LgDV8viZrJ/DMjg8UvW7b5keJQDXurfkA=";
+    })
+    # various source files are missing imports of <cstring>
+    # https://github.com/pothosware/PothosBlocks/issues/80
+    ./cstring.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.9)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace spuce/{,spuce}/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+
+    substituteInPlace spuce/qt_{fir,iir,other,window}/CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+
+    substituteInPlace {audio,blocks,comms,flow,plotters,python,soapy,widgets}/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.9)" "cmake_minimum_required(VERSION 3.10)"
+
+  '';
+
+  # poco 1.14 requires c++17
+  env.NIX_CFLAGS_COMPILE = toString [ "-std=gnu++17" ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    doxygen
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    pcre
+    poco
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+    libsForQt5.qwt6_1
+    nlohmann_json
+    soapysdr-with-plugins
+    portaudio
+    alsa-lib
+    muparserx
+    python3
+  ];
+
+  postInstall = ''
+    install -Dm644 $out/share/Pothos/Desktop/pothos-flow.desktop $out/share/applications/pothos-flow.desktop
+    install -Dm644 $out/share/Pothos/Desktop/pothos-flow-16.png $out/share/icons/hicolor/16x16/apps/pothos-flow.png
+    install -Dm644 $out/share/Pothos/Desktop/pothos-flow-22.png $out/share/icons/hicolor/22x22/apps/pothos-flow.png
+    install -Dm644 $out/share/Pothos/Desktop/pothos-flow-32.png $out/share/icons/hicolor/32x32/apps/pothos-flow.png
+    install -Dm644 $out/share/Pothos/Desktop/pothos-flow-48.png $out/share/icons/hicolor/48x48/apps/pothos-flow.png
+    install -Dm644 $out/share/Pothos/Desktop/pothos-flow-64.png $out/share/icons/hicolor/64x64/apps/pothos-flow.png
+    install -Dm644 $out/share/Pothos/Desktop/pothos-flow-128.png $out/share/icons/hicolor/128x128/apps/pothos-flow.png
+    install -Dm644 $out/share/Pothos/Desktop/pothos-flow.xml $out/share/mime/application/pothos-flow.xml
+    rm -r $out/share/Pothos/Desktop
+  '';
+
+  dontWrapQtApps = true;
+  preFixup = ''
+    # PothosUtil does not need to be wrapped
+    wrapQtApp $out/bin/PothosFlow
+    wrapQtApp $out/bin/spuce_fir_plot
+    wrapQtApp $out/bin/spuce_iir_plot
+    wrapQtApp $out/bin/spuce_other_plot
+    wrapQtApp $out/bin/spuce_window_plot
+  '';
+
+  meta = {
+    description = "Pothos data-flow framework";
+    homepage = "https://github.com/pothosware/PothosCore/wiki";
+    license = lib.licenses.boost;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/by-name/po/pothos/spuce.patch b/pkgs/by-name/po/pothos/spuce.patch
new file mode 100644
index 000000000000..ed0377540a8a
--- /dev/null
+++ b/pkgs/by-name/po/pothos/spuce.patch
@@ -0,0 +1,101 @@
+diff --git a/spuce/qt_fir/CMakeLists.txt b/spuce/qt_fir/CMakeLists.txt
+index fa2e580..e32113c 100644
+--- a/spuce/qt_fir/CMakeLists.txt
++++ b/spuce/qt_fir/CMakeLists.txt
+@@ -6,7 +6,7 @@ Message("Project spuce fir_plot")
+ set(CMAKE_INCLUDE_CURRENT_DIR ON)
+ set(CMAKE_AUTOMOC ON)
+ 
+-FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets)
++FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets PrintSupport)
+ 
+ set(SOURCES
+ 	make_filter.cpp 
+@@ -27,11 +27,7 @@ set_property(TARGET spuce_fir PROPERTY POSITION_INDEPENDENT_CODE TRUE)
+ set_property(TARGET spuce_fir_plot PROPERTY POSITION_INDEPENDENT_CODE TRUE)
+ set_property(TARGET spuce_fir_plot PROPERTY CXX_STANDARD 11)
+ 
+-TARGET_LINK_LIBRARIES(spuce_fir_plot spuce_fir ${QT_LIBRARIES} spuce)
+-QT5_USE_Modules(spuce_fir_plot Gui)
+-QT5_USE_Modules(spuce_fir_plot Core)
+-QT5_USE_Modules(spuce_fir_plot Widgets)
+-QT5_USE_Modules(spuce_fir_plot PrintSupport)
++TARGET_LINK_LIBRARIES(spuce_fir_plot spuce_fir ${QT_LIBRARIES} spuce Qt::Gui Qt::Core Qt::Widgets Qt::PrintSupport)
+ 
+ INSTALL(TARGETS spuce_fir_plot DESTINATION bin)
+ 
+diff --git a/spuce/qt_iir/CMakeLists.txt b/spuce/qt_iir/CMakeLists.txt
+index 4717226..debb5f9 100644
+--- a/spuce/qt_iir/CMakeLists.txt
++++ b/spuce/qt_iir/CMakeLists.txt
+@@ -6,7 +6,7 @@ Message("Project spuce iir_plot")
+ set(CMAKE_INCLUDE_CURRENT_DIR ON)
+ set(CMAKE_AUTOMOC ON)
+ 
+-FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets)
++FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets PrintSupport)
+ 
+ set(SOURCES
+ 	make_filter.cpp 	
+@@ -27,10 +27,6 @@ set_property(TARGET spuce_iir PROPERTY POSITION_INDEPENDENT_CODE TRUE)
+ set_property(TARGET spuce_iir_plot PROPERTY CXX_STANDARD 11)
+ set_property(TARGET spuce_iir_plot PROPERTY POSITION_INDEPENDENT_CODE TRUE)
+ 
+-TARGET_LINK_LIBRARIES(spuce_iir_plot spuce_iir ${QT_LIBRARIES} spuce)
+-QT5_USE_Modules(spuce_iir_plot Gui)
+-QT5_USE_Modules(spuce_iir_plot Core)
+-QT5_USE_Modules(spuce_iir_plot Widgets)
+-QT5_USE_Modules(spuce_iir_plot PrintSupport)
++TARGET_LINK_LIBRARIES(spuce_iir_plot spuce_iir ${QT_LIBRARIES} spuce Qt::Gui Qt::Core Qt::Widgets Qt::PrintSupport)
+ 
+ INSTALL(TARGETS spuce_iir_plot DESTINATION bin)
+diff --git a/spuce/qt_other/CMakeLists.txt b/spuce/qt_other/CMakeLists.txt
+index 29c270d..e1ed778 100644
+--- a/spuce/qt_other/CMakeLists.txt
++++ b/spuce/qt_other/CMakeLists.txt
+@@ -6,7 +6,7 @@ Message("Project spuce window_plot")
+ set(CMAKE_INCLUDE_CURRENT_DIR ON)
+ set(CMAKE_AUTOMOC ON)
+ 
+-FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets)
++FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets PrintSupport)
+ 
+ set(SOURCES	make_filter.cpp)
+ ADD_LIBRARY(spuce_other STATIC ${SOURCES})
+@@ -23,10 +23,6 @@ ADD_EXECUTABLE(spuce_other_plot ${other_plot_SOURCES} ${other_plot_HEADERS_MOC})
+ set_property(TARGET spuce_other_plot PROPERTY CXX_STANDARD 11)
+ set_property(TARGET spuce_other_plot PROPERTY POSITION_INDEPENDENT_CODE TRUE)
+ 
+-TARGET_LINK_LIBRARIES(spuce_other_plot spuce_other ${QT_LIBRARIES} spuce)
+-QT5_USE_Modules(spuce_other_plot Gui)
+-QT5_USE_Modules(spuce_other_plot Core)
+-QT5_USE_Modules(spuce_other_plot Widgets)
+-QT5_USE_Modules(spuce_other_plot PrintSupport)
++TARGET_LINK_LIBRARIES(spuce_other_plot spuce_other ${QT_LIBRARIES} spuce Qt::Gui Qt::Core Qt::Widgets Qt::PrintSupport)
+ 
+ INSTALL(TARGETS spuce_other_plot DESTINATION bin)
+diff --git a/spuce/qt_window/CMakeLists.txt b/spuce/qt_window/CMakeLists.txt
+index e95c85b..4a77ab8 100644
+--- a/spuce/qt_window/CMakeLists.txt
++++ b/spuce/qt_window/CMakeLists.txt
+@@ -6,7 +6,7 @@ Message("Project spuce window_plot")
+ set(CMAKE_INCLUDE_CURRENT_DIR ON)
+ set(CMAKE_AUTOMOC ON)
+ 
+-FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets)
++FIND_PACKAGE(Qt5 REQUIRED Gui Core Widgets PrintSupport)
+ 
+ set(SOURCES	make_filter.cpp)
+ 
+@@ -25,10 +25,6 @@ set_property(TARGET spuce_window_plot PROPERTY CXX_STANDARD 11)
+ set_property(TARGET spuce_win PROPERTY POSITION_INDEPENDENT_CODE TRUE)
+ set_property(TARGET spuce_window_plot PROPERTY POSITION_INDEPENDENT_CODE TRUE)
+ 
+-TARGET_LINK_LIBRARIES(spuce_window_plot spuce_win ${QT_LIBRARIES} spuce)
+-QT5_USE_Modules(spuce_window_plot Gui)
+-QT5_USE_Modules(spuce_window_plot Core)
+-QT5_USE_Modules(spuce_window_plot Widgets)
+-QT5_USE_Modules(spuce_window_plot PrintSupport)
++TARGET_LINK_LIBRARIES(spuce_window_plot spuce_win ${QT_LIBRARIES} spuce Qt::Gui Qt::Core Qt::Widgets Qt::PrintSupport)
+ 
+ INSTALL(TARGETS spuce_window_plot DESTINATION bin)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53e190609774..54c71beb8172 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10169,8 +10169,6 @@ with pkgs;
 
   plover = recurseIntoAttrs (libsForQt5.callPackage ../applications/misc/plover { });
 
-  pothos = libsForQt5.callPackage ../applications/radio/pothos { };
-
   # perhaps there are better apps for this task? It's how I had configured my previous system.
   # And I don't want to rewrite all rules
   profanity = callPackage ../applications/networking/instant-messengers/profanity (
