From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sqlitebrowser: move to pkgs/by-name
Date: Sat, 26 Jul 2025 13:38:29 +0000
Message-ID: <428604.patch.62f80124c109@nixpkgs.nixlore.dev>
In-Reply-To: <428604@nixpkgs.nixlore.dev>
References: <428604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428604/commits/62f80124c1092474d97dda493349f1c8af9317fd
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlitebrowser/macos.patch     | 86 +++++++++++++++++++
 pkgs/by-name/sq/sqlitebrowser/package.nix     | 54 ++++++++++++
 .../tools/database/sqlitebrowser/default.nix  | 57 ------------
 .../tools/database/sqlitebrowser/macos.patch  | 86 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 140 insertions(+), 145 deletions(-)
 create mode 100644 pkgs/by-name/sq/sqlitebrowser/macos.patch
 create mode 100644 pkgs/by-name/sq/sqlitebrowser/package.nix
 delete mode 100644 pkgs/development/tools/database/sqlitebrowser/default.nix
 delete mode 100644 pkgs/development/tools/database/sqlitebrowser/macos.patch

diff --git a/pkgs/by-name/sq/sqlitebrowser/macos.patch b/pkgs/by-name/sq/sqlitebrowser/macos.patch
new file mode 100644
index 000000000000..6da7d67a0326
--- /dev/null
+++ b/pkgs/by-name/sq/sqlitebrowser/macos.patch
@@ -0,0 +1,86 @@
+diff -ru source/CMakeLists.txt source-patched/CMakeLists.txt
+--- source/CMakeLists.txt	1970-01-01 01:00:01.000000000 +0100
++++ source-patched/CMakeLists.txt	2024-09-03 11:09:48.289053141 +0200
+@@ -39,9 +39,7 @@
+ set(CMAKE_AUTOMOC ON)
+ set(CMAKE_INCLUDE_CURRENT_DIR ON)
+ 
+-if(APPLE)
+-    add_executable(${PROJECT_NAME} MACOSX_BUNDLE)
+-elseif(WIN32)
++if(WIN32)
+     add_executable(${PROJECT_NAME} WIN32)
+ else()
+     add_executable(${PROJECT_NAME})
+@@ -106,33 +104,6 @@
+     list(PREPEND CMAKE_PREFIX_PATH ${QT5_PATH} ${SQLITE3_PATH})
+ endif()
+ 
+-
+-if(APPLE)
+-    # For Intel Mac's
+-    if(EXISTS /usr/local/opt/qt5)
+-        list(APPEND CMAKE_PREFIX_PATH "/usr/local/opt/qt5")
+-    endif()
+-
+-    # For Apple Silicon Mac's
+-    if(EXISTS /opt/homebrew/opt/qt5)
+-        list(APPEND CMAKE_PREFIX_PATH "/opt/homebrew/opt/qt5")
+-    endif()
+-    if(EXISTS /opt/homebrew/opt/sqlitefts5)
+-        list(PREPEND CMAKE_PREFIX_PATH "/opt/homebrew/opt/sqlitefts5")
+-    endif()
+-
+-    # For Apple Silicon Mac's and install dependencies via our Homebrew tap(sqlitebrowser/homebrew-tap)
+-    if(customTap AND EXISTS /opt/homebrew/opt/)
+-        list(PREPEND CMAKE_PREFIX_PATH "/opt/homebrew/opt/sqlb-qt@5")
+-        list(PREPEND CMAKE_PREFIX_PATH "/opt/homebrew/opt/sqlb-sqlite")
+-
+-        if(sqlcipher)
+-            list(APPEND SQLCIPHER_INCLUDE_DIR "/opt/homebrew/include")
+-            list(APPEND SQLCIPHER_LIBRARY "/opt/homebrew/opt/sqlb-sqlcipher/lib/libsqlcipher.0.dylib")
+-        endif()
+-    endif()
+-endif()
+-
+ find_package(Qt5 REQUIRED COMPONENTS Concurrent Gui LinguistTools Network PrintSupport Test Widgets Xml)
+ 
+ if(NOT FORCE_INTERNAL_QSCINTILLA)
+@@ -439,13 +410,6 @@
+     set(LIBSQLITE_NAME SQLite3)
+ endif()
+ 
+-# add extra library path for MacOS and FreeBSD
+-set(EXTRAPATH APPLE OR ${CMAKE_SYSTEM_NAME} MATCHES "FreeBSD")
+-if(EXTRAPATH)
+-    list(PREPEND CMAKE_PREFIX_PATH /usr/local/opt/sqlite/lib)
+-    list(PREPEND CMAKE_PREFIX_PATH /usr/local/opt/sqlitefts5/lib)
+-endif()
+-
+ find_package(${LIBSQLITE_NAME})
+ if (sqlcipher)
+     target_link_libraries(${PROJECT_NAME} SQLCipher::SQLCipher)
+@@ -510,7 +474,7 @@
+     endif()
+ endif()
+ 
+-if((NOT WIN32 AND NOT APPLE) OR MINGW)
++if(NOT WIN32 OR MINGW)
+     install(TARGETS ${PROJECT_NAME}
+         RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
+         LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
+@@ -630,14 +594,6 @@
+     )
+ endif()
+ 
+-if(APPLE)
+-    set_target_properties(${PROJECT_NAME} PROPERTIES
+-        BUNDLE True
+-        OUTPUT_NAME "DB Browser for SQLite"
+-        MACOSX_BUNDLE_INFO_PLIST ${CMAKE_SOURCE_DIR}/src/app.plist
+-    )
+-endif()
+-
+ # CPack configuration
+ set(CPACK_STRIP_FILES ON)
+ set(CPACK_DEBIAN_PACKAGE_PRIORITY optional)
diff --git a/pkgs/by-name/sq/sqlitebrowser/package.nix b/pkgs/by-name/sq/sqlitebrowser/package.nix
new file mode 100644
index 000000000000..de32f2e569dd
--- /dev/null
+++ b/pkgs/by-name/sq/sqlitebrowser/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt5,
+  sqlcipher,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sqlitebrowser";
+  version = "3.13.1";
+
+  src = fetchFromGitHub {
+    owner = "sqlitebrowser";
+    repo = "sqlitebrowser";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-bpZnO8i8MDgOm0f93pBmpy1sZLJQ9R4o4ZLnGfT0JRg=";
+  };
+
+  patches = lib.optional stdenv.hostPlatform.isDarwin ./macos.patch;
+
+  # We should be using qscintilla from nixpkgs instead of the vendored version,
+  # but qscintilla is currently in a bit of a mess as some consumers expect a
+  # -qt4 or -qt5 prefix while others do not.
+  # We *really* should get that cleaned up.
+  buildInputs = [
+    qt5.qtbase
+    sqlcipher
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin qt5.qtmacextras;
+
+  nativeBuildInputs = [
+    cmake
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
+
+  cmakeFlags = [
+    "-Dsqlcipher=1"
+    (lib.cmakeBool "ENABLE_TESTING" (finalAttrs.finalPackage.doCheck or false))
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "DB Browser for SQLite";
+    mainProgram = "sqlitebrowser";
+    homepage = "https://sqlitebrowser.org/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ peterhoeg ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/tools/database/sqlitebrowser/default.nix b/pkgs/development/tools/database/sqlitebrowser/default.nix
deleted file mode 100644
index 5a39d5126526..000000000000
--- a/pkgs/development/tools/database/sqlitebrowser/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qtbase,
-  qttools,
-  sqlcipher,
-  wrapQtAppsHook,
-  qtmacextras,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sqlitebrowser";
-  version = "3.13.1";
-
-  src = fetchFromGitHub {
-    owner = "sqlitebrowser";
-    repo = "sqlitebrowser";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-bpZnO8i8MDgOm0f93pBmpy1sZLJQ9R4o4ZLnGfT0JRg=";
-  };
-
-  patches = lib.optional stdenv.hostPlatform.isDarwin ./macos.patch;
-
-  # We should be using qscintilla from nixpkgs instead of the vendored version,
-  # but qscintilla is currently in a bit of a mess as some consumers expect a
-  # -qt4 or -qt5 prefix while others do not.
-  # We *really* should get that cleaned up.
-  buildInputs = [
-    qtbase
-    sqlcipher
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin qtmacextras;
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    wrapQtAppsHook
-  ];
-
-  cmakeFlags = [
-    "-Dsqlcipher=1"
-    (lib.cmakeBool "ENABLE_TESTING" (finalAttrs.finalPackage.doCheck or false))
-  ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "DB Browser for SQLite";
-    mainProgram = "sqlitebrowser";
-    homepage = "https://sqlitebrowser.org/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/development/tools/database/sqlitebrowser/macos.patch b/pkgs/development/tools/database/sqlitebrowser/macos.patch
deleted file mode 100644
index 6da7d67a0326..000000000000
--- a/pkgs/development/tools/database/sqlitebrowser/macos.patch
+++ /dev/null
@@ -1,86 +0,0 @@
-diff -ru source/CMakeLists.txt source-patched/CMakeLists.txt
---- source/CMakeLists.txt	1970-01-01 01:00:01.000000000 +0100
-+++ source-patched/CMakeLists.txt	2024-09-03 11:09:48.289053141 +0200
-@@ -39,9 +39,7 @@
- set(CMAKE_AUTOMOC ON)
- set(CMAKE_INCLUDE_CURRENT_DIR ON)
- 
--if(APPLE)
--    add_executable(${PROJECT_NAME} MACOSX_BUNDLE)
--elseif(WIN32)
-+if(WIN32)
-     add_executable(${PROJECT_NAME} WIN32)
- else()
-     add_executable(${PROJECT_NAME})
-@@ -106,33 +104,6 @@
-     list(PREPEND CMAKE_PREFIX_PATH ${QT5_PATH} ${SQLITE3_PATH})
- endif()
- 
--
--if(APPLE)
--    # For Intel Mac's
--    if(EXISTS /usr/local/opt/qt5)
--        list(APPEND CMAKE_PREFIX_PATH "/usr/local/opt/qt5")
--    endif()
--
--    # For Apple Silicon Mac's
--    if(EXISTS /opt/homebrew/opt/qt5)
--        list(APPEND CMAKE_PREFIX_PATH "/opt/homebrew/opt/qt5")
--    endif()
--    if(EXISTS /opt/homebrew/opt/sqlitefts5)
--        list(PREPEND CMAKE_PREFIX_PATH "/opt/homebrew/opt/sqlitefts5")
--    endif()
--
--    # For Apple Silicon Mac's and install dependencies via our Homebrew tap(sqlitebrowser/homebrew-tap)
--    if(customTap AND EXISTS /opt/homebrew/opt/)
--        list(PREPEND CMAKE_PREFIX_PATH "/opt/homebrew/opt/sqlb-qt@5")
--        list(PREPEND CMAKE_PREFIX_PATH "/opt/homebrew/opt/sqlb-sqlite")
--
--        if(sqlcipher)
--            list(APPEND SQLCIPHER_INCLUDE_DIR "/opt/homebrew/include")
--            list(APPEND SQLCIPHER_LIBRARY "/opt/homebrew/opt/sqlb-sqlcipher/lib/libsqlcipher.0.dylib")
--        endif()
--    endif()
--endif()
--
- find_package(Qt5 REQUIRED COMPONENTS Concurrent Gui LinguistTools Network PrintSupport Test Widgets Xml)
- 
- if(NOT FORCE_INTERNAL_QSCINTILLA)
-@@ -439,13 +410,6 @@
-     set(LIBSQLITE_NAME SQLite3)
- endif()
- 
--# add extra library path for MacOS and FreeBSD
--set(EXTRAPATH APPLE OR ${CMAKE_SYSTEM_NAME} MATCHES "FreeBSD")
--if(EXTRAPATH)
--    list(PREPEND CMAKE_PREFIX_PATH /usr/local/opt/sqlite/lib)
--    list(PREPEND CMAKE_PREFIX_PATH /usr/local/opt/sqlitefts5/lib)
--endif()
--
- find_package(${LIBSQLITE_NAME})
- if (sqlcipher)
-     target_link_libraries(${PROJECT_NAME} SQLCipher::SQLCipher)
-@@ -510,7 +474,7 @@
-     endif()
- endif()
- 
--if((NOT WIN32 AND NOT APPLE) OR MINGW)
-+if(NOT WIN32 OR MINGW)
-     install(TARGETS ${PROJECT_NAME}
-         RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
-         LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
-@@ -630,14 +594,6 @@
-     )
- endif()
- 
--if(APPLE)
--    set_target_properties(${PROJECT_NAME} PROPERTIES
--        BUNDLE True
--        OUTPUT_NAME "DB Browser for SQLite"
--        MACOSX_BUNDLE_INFO_PLIST ${CMAKE_SOURCE_DIR}/src/app.plist
--    )
--endif()
--
- # CPack configuration
- set(CPACK_STRIP_FILES ON)
- set(CPACK_DEBIAN_PACKAGE_PRIORITY optional)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8aac496ba84..ee832573ebf5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7600,8 +7600,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  sqlitebrowser = libsForQt5.callPackage ../development/tools/database/sqlitebrowser { };
-
   sqlite-utils = with python3Packages; toPythonApplication sqlite-utils;
 
   sqlmap = with python3Packages; toPythonApplication sqlmap;
