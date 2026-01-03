From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] radiotray-ng: move to by-name
Date: Sat, 03 Jan 2026 04:59:32 +0000
Message-ID: <476505.patch.7ce3d1a625b0@nixpkgs.nixlore.dev>
In-Reply-To: <476505@nixpkgs.nixlore.dev>
References: <476505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476505/commits/7ce3d1a625b04733b4b7be24ee93af83887bdb3b
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/radiotray-ng/default.nix            | 128 ------------------
 .../audio/radiotray-ng/no-dl-googletest.patch |  42 ------
 .../audio/radiotray-ng/tests-c++17.patch      |  25 ----
 .../ra/radiotray-ng/no-dl-googletest.patch    |  42 ++++++
 pkgs/by-name/ra/radiotray-ng/package.nix      | 128 ++++++++++++++++++
 .../by-name/ra/radiotray-ng/tests-c++17.patch |  25 ++++
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 195 insertions(+), 199 deletions(-)
 delete mode 100644 pkgs/applications/audio/radiotray-ng/default.nix
 delete mode 100644 pkgs/applications/audio/radiotray-ng/no-dl-googletest.patch
 delete mode 100644 pkgs/applications/audio/radiotray-ng/tests-c++17.patch
 create mode 100644 pkgs/by-name/ra/radiotray-ng/no-dl-googletest.patch
 create mode 100644 pkgs/by-name/ra/radiotray-ng/package.nix
 create mode 100644 pkgs/by-name/ra/radiotray-ng/tests-c++17.patch

diff --git a/pkgs/applications/audio/radiotray-ng/default.nix b/pkgs/applications/audio/radiotray-ng/default.nix
deleted file mode 100644
index 001a1024933b..000000000000
--- a/pkgs/applications/audio/radiotray-ng/default.nix
+++ /dev/null
@@ -1,128 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  # Transport
-  curl,
-  # Libraries
-  boost,
-  jsoncpp,
-  libbsd,
-  # GUI/Desktop
-  dbus,
-  glibmm,
-  gsettings-desktop-schemas,
-  hicolor-icon-theme,
-  libappindicator-gtk3,
-  libnotify,
-  libxdg_basedir,
-  wxGTK,
-  # GStreamer
-  glib-networking,
-  gst_all_1,
-  # User-agent info
-  lsb-release,
-  # rt2rtng
-  python3,
-  # Testing
-  gtest,
-  # Fixup
-  wrapGAppsHook3,
-  makeWrapper,
-}:
-
-let
-  gstInputs = with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad
-    gst-plugins-ugly
-    gst-libav
-  ];
-  # For the rt2rtng utility for converting bookmark file to -ng format
-  pythonInputs = with python3.pkgs; [
-    python
-    lxml
-  ];
-in
-stdenv.mkDerivation rec {
-  pname = "radiotray-ng";
-  version = "0.2.9";
-
-  src = fetchFromGitHub {
-    owner = "ebruck";
-    repo = "radiotray-ng";
-    tag = "v${version}";
-    hash = "sha256-rRD/IfVnOxowr2mO2BB2hcHK5ByZSmTbcgYdULogYUs=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapGAppsHook3
-    makeWrapper
-  ];
-
-  buildInputs = [
-    curl
-    boost
-    jsoncpp
-    libbsd
-    glibmm
-    hicolor-icon-theme
-    gsettings-desktop-schemas
-    libappindicator-gtk3
-    libnotify
-    libxdg_basedir
-    lsb-release
-    wxGTK
-    # for https gstreamer / libsoup
-    glib-networking
-  ]
-  ++ gstInputs
-  ++ pythonInputs;
-
-  patches = [
-    ./no-dl-googletest.patch
-    ./tests-c++17.patch
-  ];
-
-  postPatch = ''
-    for x in package/CMakeLists.txt include/radiotray-ng/common.hpp data/*.desktop; do
-      substituteInPlace $x --replace /usr $out
-    done
-    substituteInPlace package/CMakeLists.txt --replace /etc/xdg/autostart $out/etc/xdg/autostart
-
-    # We don't find the radiotray-ng-notification icon otherwise
-    substituteInPlace data/radiotray-ng.desktop \
-      --replace radiotray-ng-notification radiotray-ng-on
-    substituteInPlace data/rtng-bookmark-editor.desktop \
-      --replace radiotray-ng-notification radiotray-ng-on
-  '';
-
-  cmakeFlags = [
-    "-DBUILD_TESTS=${if doCheck then "ON" else "OFF"}"
-  ];
-
-  # 'wxFont::wxFont(int, int, int, int, bool, const wxString&, wxFontEncoding)' is deprecated
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
-
-  nativeCheckInputs = [ gtest ];
-  doCheck = !stdenv.hostPlatform.isAarch64; # single failure that I can't explain
-
-  preFixup = ''
-    gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ dbus ]})
-    wrapProgram $out/bin/rt2rtng --prefix PYTHONPATH : $PYTHONPATH
-  '';
-
-  meta = {
-    description = "Internet radio player for linux";
-    homepage = "https://github.com/ebruck/radiotray-ng";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/audio/radiotray-ng/no-dl-googletest.patch b/pkgs/applications/audio/radiotray-ng/no-dl-googletest.patch
deleted file mode 100644
index 8f2aa7c073da..000000000000
--- a/pkgs/applications/audio/radiotray-ng/no-dl-googletest.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 5338579..a28e58f 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -92,25 +92,7 @@ endif()
-
- # build tests? Then we need googletest...
- if (BUILD_TESTS)
--    include(ExternalProject)
--
--    ExternalProject_Add(googletest
--        PREFIX "${CMAKE_CURRENT_BINARY_DIR}/googletest"
--        URL https://github.com/google/googletest/releases/download/v1.15.2/googletest-1.15.2.tar.gz
--        URL_HASH SHA256=7b42b4d6ed48810c5362c265a17faebe90dc2373c885e5216439d37927f02926
--        DOWNLOAD_EXTRACT_TIMESTAMP true
--        TIMEOUT 30
--        DOWNLOAD_NO_PROGRESS true
--        INSTALL_COMMAND "")
--
--    ExternalProject_Get_Property(googletest SOURCE_DIR)
--    include_directories(${SOURCE_DIR}/googlemock/include ${SOURCE_DIR}/googletest/include)
--    ExternalProject_Get_Property(googletest BINARY_DIR)
--    link_directories(${BINARY_DIR}/lib)
-     set(GMOCK_BOTH_LIBRARIES gmock_main gmock gtest)
--    set_property(DIRECTORY PROPERTY CLEAN_NO_CUSTOM "${CMAKE_CURRENT_BINARY_DIR}/googletest")
--    unset(SOURCE_DIR)
--    unset(BINARY_DIR)
-
-     enable_testing()
-     add_subdirectory(tests)
-diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
-index 859c048..58ab5c2 100644
---- a/tests/CMakeLists.txt
-+++ b/tests/CMakeLists.txt
-@@ -2,7 +2,6 @@ include(GoogleTest)
-
- function(add_gmock_test target)
-     add_executable(${target} ${ARGN})
--    add_dependencies(${target} googletest)
-     target_link_libraries(${target} config playlist bookmarks event_bus ${GMOCK_BOTH_LIBRARIES} ${XDG_BASEDIR_LIBRARIES} ${Boost_LIBRARIES} ${CURL_LIBRARIES} ${JSONCPP_LIBRARIES} pthread)
-     target_include_directories(${target} PRIVATE ${JSONCPP_INCLUDE_DIRS})
-     gtest_discover_tests(${target})
diff --git a/pkgs/applications/audio/radiotray-ng/tests-c++17.patch b/pkgs/applications/audio/radiotray-ng/tests-c++17.patch
deleted file mode 100644
index 750c12f6d211..000000000000
--- a/pkgs/applications/audio/radiotray-ng/tests-c++17.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
-index 58ab5c2..4f56a25 100644
---- a/tests/CMakeLists.txt
-+++ b/tests/CMakeLists.txt
-@@ -1,5 +1,7 @@
- include(GoogleTest)
- 
-+set(CMAKE_CXX_STANDARD 17)
-+
- function(add_gmock_test target)
-     add_executable(${target} ${ARGN})
-     target_link_libraries(${target} config playlist bookmarks event_bus ${GMOCK_BOTH_LIBRARIES} ${XDG_BASEDIR_LIBRARIES} ${Boost_LIBRARIES} ${CURL_LIBRARIES} ${JSONCPP_LIBRARIES} pthread)
-diff --git a/tests/bookmarks_test.cpp b/tests/bookmarks_test.cpp
-index 2d72356..97f898a 100644
---- a/tests/bookmarks_test.cpp
-+++ b/tests/bookmarks_test.cpp
-@@ -215,7 +215,7 @@ TEST(Bookmarks, test_that_stations_are_added_and_removed_from_a_group_and_moved)
- 	ASSERT_FALSE(bm[0].stations[0].notifications);
- 
- 	// vector only throws when using at()
--	EXPECT_THROW(bm[0].stations.at(100), std::out_of_range);
-+	EXPECT_THROW(static_cast<void>(bm[0].stations.at(100)), std::out_of_range);
- 	EXPECT_THROW(bm[1], std::out_of_range);
- }
- 
diff --git a/pkgs/by-name/ra/radiotray-ng/no-dl-googletest.patch b/pkgs/by-name/ra/radiotray-ng/no-dl-googletest.patch
new file mode 100644
index 000000000000..8f2aa7c073da
--- /dev/null
+++ b/pkgs/by-name/ra/radiotray-ng/no-dl-googletest.patch
@@ -0,0 +1,42 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 5338579..a28e58f 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -92,25 +92,7 @@ endif()
+
+ # build tests? Then we need googletest...
+ if (BUILD_TESTS)
+-    include(ExternalProject)
+-
+-    ExternalProject_Add(googletest
+-        PREFIX "${CMAKE_CURRENT_BINARY_DIR}/googletest"
+-        URL https://github.com/google/googletest/releases/download/v1.15.2/googletest-1.15.2.tar.gz
+-        URL_HASH SHA256=7b42b4d6ed48810c5362c265a17faebe90dc2373c885e5216439d37927f02926
+-        DOWNLOAD_EXTRACT_TIMESTAMP true
+-        TIMEOUT 30
+-        DOWNLOAD_NO_PROGRESS true
+-        INSTALL_COMMAND "")
+-
+-    ExternalProject_Get_Property(googletest SOURCE_DIR)
+-    include_directories(${SOURCE_DIR}/googlemock/include ${SOURCE_DIR}/googletest/include)
+-    ExternalProject_Get_Property(googletest BINARY_DIR)
+-    link_directories(${BINARY_DIR}/lib)
+     set(GMOCK_BOTH_LIBRARIES gmock_main gmock gtest)
+-    set_property(DIRECTORY PROPERTY CLEAN_NO_CUSTOM "${CMAKE_CURRENT_BINARY_DIR}/googletest")
+-    unset(SOURCE_DIR)
+-    unset(BINARY_DIR)
+
+     enable_testing()
+     add_subdirectory(tests)
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index 859c048..58ab5c2 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -2,7 +2,6 @@ include(GoogleTest)
+
+ function(add_gmock_test target)
+     add_executable(${target} ${ARGN})
+-    add_dependencies(${target} googletest)
+     target_link_libraries(${target} config playlist bookmarks event_bus ${GMOCK_BOTH_LIBRARIES} ${XDG_BASEDIR_LIBRARIES} ${Boost_LIBRARIES} ${CURL_LIBRARIES} ${JSONCPP_LIBRARIES} pthread)
+     target_include_directories(${target} PRIVATE ${JSONCPP_INCLUDE_DIRS})
+     gtest_discover_tests(${target})
diff --git a/pkgs/by-name/ra/radiotray-ng/package.nix b/pkgs/by-name/ra/radiotray-ng/package.nix
new file mode 100644
index 000000000000..75eed14164ff
--- /dev/null
+++ b/pkgs/by-name/ra/radiotray-ng/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  # Transport
+  curl,
+  # Libraries
+  boost,
+  jsoncpp,
+  libbsd,
+  # GUI/Desktop
+  dbus,
+  glibmm,
+  gsettings-desktop-schemas,
+  hicolor-icon-theme,
+  libappindicator-gtk3,
+  libnotify,
+  libxdg_basedir,
+  wxGTK32,
+  # GStreamer
+  glib-networking,
+  gst_all_1,
+  # User-agent info
+  lsb-release,
+  # rt2rtng
+  python3,
+  # Testing
+  gtest,
+  # Fixup
+  wrapGAppsHook3,
+  makeWrapper,
+}:
+
+let
+  gstInputs = with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-libav
+  ];
+  # For the rt2rtng utility for converting bookmark file to -ng format
+  pythonInputs = with python3.pkgs; [
+    python
+    lxml
+  ];
+in
+stdenv.mkDerivation rec {
+  pname = "radiotray-ng";
+  version = "0.2.9";
+
+  src = fetchFromGitHub {
+    owner = "ebruck";
+    repo = "radiotray-ng";
+    tag = "v${version}";
+    hash = "sha256-rRD/IfVnOxowr2mO2BB2hcHK5ByZSmTbcgYdULogYUs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+    makeWrapper
+  ];
+
+  buildInputs = [
+    curl
+    boost
+    jsoncpp
+    libbsd
+    glibmm
+    hicolor-icon-theme
+    gsettings-desktop-schemas
+    libappindicator-gtk3
+    libnotify
+    libxdg_basedir
+    lsb-release
+    wxGTK32
+    # for https gstreamer / libsoup
+    glib-networking
+  ]
+  ++ gstInputs
+  ++ pythonInputs;
+
+  patches = [
+    ./no-dl-googletest.patch
+    ./tests-c++17.patch
+  ];
+
+  postPatch = ''
+    for x in package/CMakeLists.txt include/radiotray-ng/common.hpp data/*.desktop; do
+      substituteInPlace $x --replace /usr $out
+    done
+    substituteInPlace package/CMakeLists.txt --replace /etc/xdg/autostart $out/etc/xdg/autostart
+
+    # We don't find the radiotray-ng-notification icon otherwise
+    substituteInPlace data/radiotray-ng.desktop \
+      --replace radiotray-ng-notification radiotray-ng-on
+    substituteInPlace data/rtng-bookmark-editor.desktop \
+      --replace radiotray-ng-notification radiotray-ng-on
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+  ];
+
+  # 'wxFont::wxFont(int, int, int, int, bool, const wxString&, wxFontEncoding)' is deprecated
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
+  nativeCheckInputs = [ gtest ];
+  doCheck = !stdenv.hostPlatform.isAarch64; # single failure that I can't explain
+
+  preFixup = ''
+    gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ dbus ]})
+    wrapProgram $out/bin/rt2rtng --prefix PYTHONPATH : $PYTHONPATH
+  '';
+
+  meta = {
+    description = "Internet radio player for linux";
+    homepage = "https://github.com/ebruck/radiotray-ng";
+    license = lib.licenses.gpl3;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/ra/radiotray-ng/tests-c++17.patch b/pkgs/by-name/ra/radiotray-ng/tests-c++17.patch
new file mode 100644
index 000000000000..750c12f6d211
--- /dev/null
+++ b/pkgs/by-name/ra/radiotray-ng/tests-c++17.patch
@@ -0,0 +1,25 @@
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index 58ab5c2..4f56a25 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -1,5 +1,7 @@
+ include(GoogleTest)
+ 
++set(CMAKE_CXX_STANDARD 17)
++
+ function(add_gmock_test target)
+     add_executable(${target} ${ARGN})
+     target_link_libraries(${target} config playlist bookmarks event_bus ${GMOCK_BOTH_LIBRARIES} ${XDG_BASEDIR_LIBRARIES} ${Boost_LIBRARIES} ${CURL_LIBRARIES} ${JSONCPP_LIBRARIES} pthread)
+diff --git a/tests/bookmarks_test.cpp b/tests/bookmarks_test.cpp
+index 2d72356..97f898a 100644
+--- a/tests/bookmarks_test.cpp
++++ b/tests/bookmarks_test.cpp
+@@ -215,7 +215,7 @@ TEST(Bookmarks, test_that_stations_are_added_and_removed_from_a_group_and_moved)
+ 	ASSERT_FALSE(bm[0].stations[0].notifications);
+ 
+ 	// vector only throws when using at()
+-	EXPECT_THROW(bm[0].stations.at(100), std::out_of_range);
++	EXPECT_THROW(static_cast<void>(bm[0].stations.at(100)), std::out_of_range);
+ 	EXPECT_THROW(bm[1], std::out_of_range);
+ }
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19b97af60743..8872d07eed22 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11683,10 +11683,6 @@ with pkgs;
     fltk = fltk13;
   };
 
-  radiotray-ng = callPackage ../applications/audio/radiotray-ng {
-    wxGTK = wxGTK32;
-  };
-
   rawtherapee = callPackage ../applications/graphics/rawtherapee {
     fftw = fftwSinglePrec;
   };
