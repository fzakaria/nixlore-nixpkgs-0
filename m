From: "Seraphim R. Pardee" <me@srp.life>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpkedit: 4.4.2 -> 5.0.0-beta.1
Date: Mon, 22 Sep 2025 02:28:15 +0000
Message-ID: <445121.patch.db4127b086d3@nixpkgs.nixlore.dev>
In-Reply-To: <445121@nixpkgs.nixlore.dev>
References: <445121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445121/commits/db4127b086d320085df239cfc9a3ffeeb46c371a
X-GitHub-Login: RdrSeraphim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpkedit/package.nix           |  37 ++--
 .../patches/fix-config-and-i18n-paths.patch   |  21 --
 .../vpkedit/patches/fix-installer-cmake.patch | 181 +++---------------
 .../patches/fix-miniz-cmake-dirs.patch        |  28 ---
 .../vpkedit/patches/fix-minizip-cmake.patch   |  13 ++
 5 files changed, 54 insertions(+), 226 deletions(-)
 delete mode 100644 pkgs/by-name/vp/vpkedit/patches/fix-config-and-i18n-paths.patch
 delete mode 100644 pkgs/by-name/vp/vpkedit/patches/fix-miniz-cmake-dirs.patch
 create mode 100644 pkgs/by-name/vp/vpkedit/patches/fix-minizip-cmake.patch

diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
index 74caa9220c66..c2d50600b63f 100644
--- a/pkgs/by-name/vp/vpkedit/package.nix
+++ b/pkgs/by-name/vp/vpkedit/package.nix
@@ -11,6 +11,7 @@
   xz,
   zstd,
   cryptopp,
+  mesa,
   pkg-config,
   makeWrapper,
   versionCheckHook,
@@ -18,14 +19,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vpkedit";
-  version = "4.4.2";
+  version = "5.0.0-beta.1";
 
   src = fetchFromGitHub {
     owner = "craftablescience";
     repo = "VPKEdit";
-    tag = "v${finalAttrs.version}";
+    tag = "v5.0.0.1";
     fetchSubmodules = true;
-    hash = "sha256-bxY190G12djkyfprrNt83+qzya44fnYV6Ij7D8SWelQ=";
+    hash = "sha256-CPL+pPVrkbTIktskRsgHHgarg4edf0s3U2pnJ5/6h8E=";
   };
 
   # The following sources should be updated according to what was available
@@ -34,22 +35,22 @@ stdenv.mkDerivation (finalAttrs: {
   # FetchContent trying to pull stuff over the network.
   #
   #
-  # v4.4.2
+  # v5.0.0.1
   # |
-  # --> src/thirdparty/sourcepp @ 5bb0e05
+  # --> ext/shared/sourcepp @ 6ba306a
   #   |
-  #   --> ext/cryptopp (which is actually cryptopp-cmake) @ d2b07a
+  #   --> ext/cryptopp (which is actually cryptopp-cmake) @ edb9a71
   #   | |
   #   | --> sources cryptopp (the actual one) from latest release tag of https://github.com/weidai11/cryptopp
   #   |
-  #   --> ext/minizip-ng @ fe5fedc
+  #   --> ext/minizip-ng @ 2c0dc5d
   #     |
   #     --> sources zlib from stable branch of https://github.com/zlib-ng/zlib-ng (pinned to latest release tag)
   #     |
-  #     --> sources bzip2 from master branch of https://sourceware.org/git/bzip
+  #     --> sources bzip2 from master branch of https://gitlab.com/bzip2/bzip2
+  #     |   (we would use this here, but bzip2 in our pkgs still uses the sourceware repo)
   #     |
   #     --> sources xz from master branch of https://github.com/tukaani-project/xz
-  #     |   (i used the most recent release tag. slightly newer than what would've been used, but only minor version changes)
   #     |
   #     --> sources zstd from release branch of https://github.com/facebook/zstd (pinned to latest release tag)
 
@@ -73,8 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   xz-src = fetchgit {
     url = "https://github.com/tukaani-project/xz.git";
-    tag = "v5.8.0";
-    hash = "sha256-oH9aI5norOBIzyybYU3SnHJL8PXJ9lmZRX/RN0e+NXs=";
+    rev = "dd4a1b259936880e04669b43e778828b60619860";
+    hash = "sha256-KRHrjAKPiQw5Z/JjL8+1S08F2e70AQsOR1VFbZ9ke4c=";
   };
 
   zstd-src = fetchgit {
@@ -99,29 +100,27 @@ stdenv.mkDerivation (finalAttrs: {
     xz
     zlib-ng
     zstd
+    mesa
   ];
 
   cmakeFlags = with finalAttrs; [
     (lib.cmakeFeature "CRYPTOPP_SOURCES" "${cryptopp-src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ZLIB" "${zlib-src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_BZIP2" "${bzip2-src}")
+    (lib.cmakeFeature "BZIP2_SOURCE_DIR" "${bzip2-src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LIBLZMA" "${xz-src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ZSTD" "${zstd-src}")
     (lib.cmakeBool "MZ_OPENSSL" true)
   ];
 
   patches = [
-    ./patches/fix-config-and-i18n-paths.patch
     ./patches/fix-installer-cmake.patch
-    ./patches/fix-miniz-cmake-dirs.patch
+    ./patches/fix-minizip-cmake.patch
   ];
 
-  postInstall = ''
-    mkdir -p $out/lib/vpkedit/i18n
-    mv *.qm $out/lib/vpkedit/i18n
-    substituteInPlace $out/share/applications/vpkedit.desktop \
-      --replace-fail "/opt/vpkedit/vpkedit" "vpkedit"
-  '';
+  qtWrapperArgs = [
+    "--set __EGL_VENDOR_LIBRARY_DIRS ${mesa}/share/glvnd/egl_vendor.d"
+  ];
 
   nativeInstallCheckInputs = [
     versionCheckHook
diff --git a/pkgs/by-name/vp/vpkedit/patches/fix-config-and-i18n-paths.patch b/pkgs/by-name/vp/vpkedit/patches/fix-config-and-i18n-paths.patch
deleted file mode 100644
index bfdbb1bf61f0..000000000000
--- a/pkgs/by-name/vp/vpkedit/patches/fix-config-and-i18n-paths.patch
+++ /dev/null
@@ -1,21 +0,0 @@
---- a/src/gui/Main.cpp
-+++ b/src/gui/Main.cpp
-@@ -28,7 +28,8 @@
- 
- 	std::unique_ptr<QSettings> options;
- 	if (Options::isStandalone()) {
--		auto configPath = QApplication::applicationDirPath() + "/config.ini";
-+		QString defaultConfigPath = qEnvironmentVariable("HOME") + "/.config/vpkedit";
-+		auto configPath = qEnvironmentVariable("XDG_CONFIG_HOME", defaultConfigPath) + "/vpkedit/config.ini";
- 		options = std::make_unique<QSettings>(configPath, QSettings::Format::IniFormat);
- 	} else {
- 		options = std::make_unique<QSettings>();
-@@ -42,7 +43,7 @@
- 		QCoreApplication::installTranslator(&translatorQtBase);
- 	}
- 	QTranslator translator;
--	if (translator.load(locale, PROJECT_NAME.data(), "_", ":/i18n")) {
-+	if (translator.load(locale, PROJECT_NAME.data(), "_", QApplication::applicationDirPath() + "/../lib/vpkedit/i18n")) {
- 		QCoreApplication::installTranslator(&translator);
- 	}
- 
diff --git a/pkgs/by-name/vp/vpkedit/patches/fix-installer-cmake.patch b/pkgs/by-name/vp/vpkedit/patches/fix-installer-cmake.patch
index a076e0e08a1f..00924f342f50 100644
--- a/pkgs/by-name/vp/vpkedit/patches/fix-installer-cmake.patch
+++ b/pkgs/by-name/vp/vpkedit/patches/fix-installer-cmake.patch
@@ -1,162 +1,27 @@
---- a/src/installer/_installer.cmake
-+++ b/src/installer/_installer.cmake
-@@ -1,120 +1,40 @@
- # Set up install rules
- install(TARGETS ${PROJECT_NAME}cli
--        DESTINATION .)
-+	DESTINATION "bin")
- 
- install(TARGETS ${PROJECT_NAME}
--        DESTINATION .)
-+	DESTINATION "bin")
- 
- install(FILES
-         "${CMAKE_CURRENT_SOURCE_DIR}/CREDITS.md"
-         "${CMAKE_CURRENT_SOURCE_DIR}/LICENSE"
--        "${CMAKE_CURRENT_LIST_DIR}/.nonportable"
--        DESTINATION .)
-+	DESTINATION "share/licenses/${PROJECT_NAME}")
- 
- foreach(${PROJECT_NAME}_QTBASE_TRANSLATION IN LISTS ${PROJECT_NAME}_QTBASE_TRANSLATIONS)
-     install(FILES "${${PROJECT_NAME}_QTBASE_TRANSLATION}"
--            DESTINATION i18n)
-+	    DESTINATION "lib/${PROJECT_NAME}/i18n")
- endforeach()
- 
--if(WIN32)
--    install(IMPORTED_RUNTIME_ARTIFACTS
--            Qt6::Core Qt6::Gui Qt6::Widgets Qt6::Network Qt6::OpenGL Qt6::OpenGLWidgets Qt6::Svg
--            RUNTIME DESTINATION .
--            LIBRARY DESTINATION .)
--
--    install(FILES "${QT_BASEDIR}/bin/opengl32sw.dll"
--            DESTINATION .)
--
--    install(FILES "${QT_BASEDIR}/plugins/imageformats/qwebp${QT_LIB_SUFFIX}.dll"
--            DESTINATION imageformats)
--
--    install(FILES "${QT_BASEDIR}/plugins/platforms/qwindows${QT_LIB_SUFFIX}.dll"
--            DESTINATION platforms)
--
--    install(FILES "${QT_BASEDIR}/plugins/styles/qwindowsvistastyle${QT_LIB_SUFFIX}.dll"
--            DESTINATION styles)
--
--    install(FILES
--            "${QT_BASEDIR}/plugins/tls/qcertonlybackend${QT_LIB_SUFFIX}.dll"
--            "${QT_BASEDIR}/plugins/tls/qschannelbackend${QT_LIB_SUFFIX}.dll"
--            DESTINATION tls)
--
--    # NSIS install commands
--    configure_file(
--            "${CMAKE_CURRENT_LIST_DIR}/win/InstallCommands.nsh.in"
--            "${CMAKE_CURRENT_LIST_DIR}/win/generated/InstallCommands.nsh"
--            @ONLY)
--
--    # NSIS uninstall commands
--    configure_file(
--            "${CMAKE_CURRENT_LIST_DIR}/win/UninstallCommands.nsh.in"
--            "${CMAKE_CURRENT_LIST_DIR}/win/generated/UninstallCommands.nsh"
--            @ONLY)
--elseif(UNIX)
--    if (DEFINED QT_BASEDIR)
--        # If this is a custom install, we've copied the Qt libraries to the build directory and done special fixups
--        install(FILES
--                "${CMAKE_BINARY_DIR}/libQt6Core.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6Gui.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6Widgets.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6Network.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6OpenGL.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6OpenGLWidgets.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6Svg.so.6"
--
--                # Required by plugins
--                "${CMAKE_BINARY_DIR}/libicudata.so.56"
--                "${CMAKE_BINARY_DIR}/libicui18n.so.56"
--                "${CMAKE_BINARY_DIR}/libicuuc.so.56"
--                "${CMAKE_BINARY_DIR}/libQt6DBus.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6EglFSDeviceIntegration.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6EglFsKmsSupport.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6WaylandClient.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6WaylandEglClientHwIntegration.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6WlShellIntegration.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6XcbQpa.so.6"
--                DESTINATION .)
--
--        install(DIRECTORY
--                "${CMAKE_BINARY_DIR}/egldeviceintegrations"
--                "${CMAKE_BINARY_DIR}/imageformats"
--                "${CMAKE_BINARY_DIR}/platforminputcontexts"
--                "${CMAKE_BINARY_DIR}/platforms"
--                "${CMAKE_BINARY_DIR}/platformthemes"
--                "${CMAKE_BINARY_DIR}/tls"
--                "${CMAKE_BINARY_DIR}/wayland-decoration-client"
--                "${CMAKE_BINARY_DIR}/wayland-graphics-integration-client"
--                "${CMAKE_BINARY_DIR}/wayland-shell-integration"
--                "${CMAKE_BINARY_DIR}/xcbglintegrations"
--                DESTINATION .)
+--- a/install/_install.cmake
++++ b/install/_install.cmake
+@@ -116,20 +116,9 @@
+     file(READ "${CMAKE_CURRENT_LIST_DIR}/win/generated/UninstallCommands.nsh" CPACK_NSIS_EXTRA_UNINSTALL_COMMANDS)
+     list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_LIST_DIR}/win") # NSIS.template.in, NSIS.InstallOptions.ini.in
+ else()
+-    if(CPACK_GENERATOR STREQUAL "DEB")
+-        set(CPACK_DEBIAN_PACKAGE_MAINTAINER "${CPACK_PACKAGE_VENDOR} <${CPACK_PACKAGE_CONTACT}>")
+-        set(CPACK_DEBIAN_PACKAGE_DEPENDS "libxcb-cursor0, libqt6core6 (>= 6.4.2), libqt6dbus6 (>= 6.4.2), libqt6gui6 (>= 6.4.2), libqt6widgets6 (>= 6.4.2), libqt6network6 (>= 6.4.2), libqt6opengl6 (>= 6.4.2), libqt6openglwidgets6 (>= 6.4.2), libqt6svg6 (>= 6.4.2)")
+-        set(CPACK_DEBIAN_COMPRESSION_TYPE "zstd")
+-    elseif(CPACK_GENERATOR STREQUAL "RPM")
+-        set(CPACK_RPM_PACKAGE_LICENSE "MIT")
+-        set(CPACK_RPM_PACKAGE_REQUIRES "libxcb, qt6-qtbase >= 6.4.2, qt6-qtbase-gui >= 6.4.2, qt6-qtsvg >= 6.4.2")
+-        if(CMAKE_VERSION VERSION_LESS "3.31")
+-            set(CPACK_RPM_COMPRESSION_TYPE "xz")
+-        else()
+-            set(CPACK_RPM_COMPRESSION_TYPE "zstd")
+-        endif()
 -    else()
--        install(IMPORTED_RUNTIME_ARTIFACTS
--                Qt6::Core Qt6::Gui Qt6::Widgets Qt6::Network Qt6::OpenGL Qt6::OpenGLWidgets Qt6::Svg
--                RUNTIME DESTINATION .
--                LIBRARY DESTINATION .)
+-        message(FATAL_ERROR "CPACK_GENERATOR is unset! Only DEB and RPM generators are supported.")
 -    endif()
--
--    # Desktop file
--    configure_file(
--            "${CMAKE_CURRENT_LIST_DIR}/linux/desktop.in"
--            "${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}.desktop")
--    install(FILES "${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}.desktop"
--            DESTINATION "/usr/share/applications/")
--    install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/branding/logo.png"
--            DESTINATION "/usr/share/pixmaps/"
--            RENAME "${PROJECT_NAME}.png")
--
--    # MIME type info
--    configure_file(
--            "${CMAKE_CURRENT_LIST_DIR}/linux/mime-type.xml.in"
--            "${CMAKE_CURRENT_LIST_DIR}/linux/generated/mime-type.xml")
--    install(FILES "${CMAKE_CURRENT_LIST_DIR}/linux/generated/mime-type.xml"
--            DESTINATION "/usr/share/mime/packages/"
--            RENAME "${PROJECT_NAME}.xml")
--    install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/branding/logo.png"
--            DESTINATION "/usr/share/icons/hicolor/128x128/mimetypes/"
--            RENAME "application-x-vpkedit.png")
--endif()
-+# Desktop file
-+configure_file(
-+        "${CMAKE_CURRENT_LIST_DIR}/linux/desktop.in"
-+        "${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}.desktop")
-+install(FILES "${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}.desktop"
-+        DESTINATION "share/applications/")
-+install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/branding/logo.png"
-+        DESTINATION "share/pixmaps/"
-+        RENAME "${PROJECT_NAME}.png")
-+
-+# MIME type info
-+configure_file(
-+        "${CMAKE_CURRENT_LIST_DIR}/linux/mime-type.xml.in"
-+        "${CMAKE_CURRENT_LIST_DIR}/linux/generated/mime-type.xml")
-+install(FILES "${CMAKE_CURRENT_LIST_DIR}/linux/generated/mime-type.xml"
-+        DESTINATION "share/mime/packages/"
-+        RENAME "${PROJECT_NAME}.xml")
-+install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/branding/logo.png"
-+        DESTINATION "share/icons/hicolor/128x128/mimetypes/"
-+        RENAME "application-x-vpkedit.png")
- 
- # CPack stuff
- set(CPACK_PACKAGE_NAME ${PROJECT_NAME_PRETTY})
-@@ -154,14 +74,5 @@
-     set(CPACK_PACKAGING_INSTALL_PREFIX "/opt/${PROJECT_NAME}")
-     set(CPACK_DEBIAN_PACKAGE_DEPENDS "libxcb-cursor0")
-     set(CPACK_DEBIAN_COMPRESSION_TYPE "zstd")
--
--    # Add symlinks so it can be ran from anywhere
--    install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink /opt/${PROJECT_NAME}/${PROJECT_NAME}cli ${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}cli)")
--    install(FILES "${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}cli"
--            DESTINATION "/usr/bin")
--
--    install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink /opt/${PROJECT_NAME}/${PROJECT_NAME} ${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME})")
--    install(FILES "${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}"
--            DESTINATION "/usr/bin")
++    set(CPACK_GENERATOR "DEB" CACHE INTERNAL "" FORCE)
++    set(CPACK_DEBIAN_PACKAGE_MAINTAINER "${CPACK_PACKAGE_VENDOR} <${CPACK_PACKAGE_CONTACT}>")
++    set(CPACK_DEBIAN_PACKAGE_DEPENDS "libxcb-cursor0, libqt6core6 (>= 6.4.2), libqt6dbus6 (>= 6.4.2), libqt6gui6 (>= 6.4.2), libqt6widgets6 (>= 6.4.2), libqt6network6 (>= 6.4.2), libqt6opengl6 (>= 6.4.2), libqt6openglwidgets6 (>= 6.4.2), libqt6svg6 (>= 6.4.2)")
++    set(CPACK_DEBIAN_COMPRESSION_TYPE "zstd")
  endif()
  include(CPack)
diff --git a/pkgs/by-name/vp/vpkedit/patches/fix-miniz-cmake-dirs.patch b/pkgs/by-name/vp/vpkedit/patches/fix-miniz-cmake-dirs.patch
deleted file mode 100644
index 456065b7843f..000000000000
--- a/pkgs/by-name/vp/vpkedit/patches/fix-miniz-cmake-dirs.patch
+++ /dev/null
@@ -1,28 +0,0 @@
---- a/src/shared/thirdparty/sourcepp/ext/miniz/miniz.pc.in
-+++ b/src/shared/thirdparty/sourcepp/ext/miniz/miniz.pc.in
-@@ -1,13 +1,12 @@
--prefix=@CMAKE_INSTALL_PREFIX@
--exec_prefix=${prefix}
--libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
--includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@/@PROJECT_NAME@
--
--Name: @PROJECT_NAME@
--Description: @PROJECT_DESCRIPTION@
--Version: @MINIZ_VERSION@
--URL: @PROJECT_HOMEPAGE_URL@
--
--Requires:
--Libs: -L${libdir} -lminiz
--Cflags: -I${includedir}
-+prefix=@CMAKE_INSTALL_PREFIX@
-+libdir=@CMAKE_INSTALL_FULL_LIBDIR@
-+includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@/@PROJECT_NAME@
-+
-+Name: @PROJECT_NAME@
-+Description: @PROJECT_DESCRIPTION@
-+Version: @MINIZ_VERSION@
-+URL: @PROJECT_HOMEPAGE_URL@
-+
-+Requires:
-+Libs: -L${libdir} -lminiz
-+Cflags: -I${includedir}
diff --git a/pkgs/by-name/vp/vpkedit/patches/fix-minizip-cmake.patch b/pkgs/by-name/vp/vpkedit/patches/fix-minizip-cmake.patch
new file mode 100644
index 000000000000..261291247d9c
--- /dev/null
+++ b/pkgs/by-name/vp/vpkedit/patches/fix-minizip-cmake.patch
@@ -0,0 +1,13 @@
+--- a/ext/shared/sourcepp/ext/minizip-ng/CMakeLists.txt
++++ b/ext/shared/sourcepp/ext/minizip-ng/CMakeLists.txt
+@@ -257,10 +257,6 @@
+         set(PC_PRIVATE_LIBS "${PC_PRIVATE_LIBS} -lbz2")
+     elseif(MZ_FETCH_LIBS)
+         clone_repo(bzip2 https://gitlab.com/bzip2/bzip2.git master)
+-        set(BZ_VERSION "1.1.0")
+-        configure_file (
+-            ${BZIP2_SOURCE_DIR}/bz_version.h.in
+-            ${BZIP2_SOURCE_DIR}/bz_version.h)
+ 
+         # BZip2 repository does not support cmake so we have to create
+         # the bzip2 library ourselves
