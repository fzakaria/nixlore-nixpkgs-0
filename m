From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] gargoyle: fix fonts and themes on darwin
Date: Wed, 25 Nov 2026 10:07:35 +0000
Message-ID: <592968.patch.e98174896669@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/e98174896669c569b274b7d77d70d2b6a0637294
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit d1904c50af8f90d19b1ca9d036ea9cfd0e86edd7)
---
 .../ga/gargoyle/macos-qt-datadir.patch        | 44 +++++++++++++++++++
 pkgs/by-name/ga/gargoyle/package.nix          |  3 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ga/gargoyle/macos-qt-datadir.patch

diff --git a/pkgs/by-name/ga/gargoyle/macos-qt-datadir.patch b/pkgs/by-name/ga/gargoyle/macos-qt-datadir.patch
new file mode 100644
index 000000000000..f2531c73817e
--- /dev/null
+++ b/pkgs/by-name/ga/gargoyle/macos-qt-datadir.patch
@@ -0,0 +1,44 @@
+From a1b2c4b479ae545d857404197d2797b6ac7427ec Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Sat, 21 Nov 2026 09:46:11 -0300
+Subject: [PATCH] macOS: Tell Qt builds outside the app bundle where data files
+ are
+
+---
+ garglk/CMakeLists.txt | 4 ++++
+ garglk/sysqt.cpp      | 4 +++-
+ 2 files changed, 7 insertions(+), 1 deletion(-)
+
+diff --git a/garglk/CMakeLists.txt b/garglk/CMakeLists.txt
+index 5682cecc..5eb98615 100644
+--- a/garglk/CMakeLists.txt
++++ b/garglk/CMakeLists.txt
+@@ -135,6 +135,10 @@ warnings(garglk-common)
+ if(UNIX AND NOT APPLE)
+     target_compile_definitions(garglk-common PRIVATE "GARGLKINI=\"${GARGLKINI}\"")
+     target_compile_definitions(garglk-common PRIVATE "GARGLK_CONFIG_DATADIR=\"${CMAKE_INSTALL_FULL_DATAROOTDIR}/gargoyle\"")
++elseif(APPLE AND NOT DIST_INSTALL)
++    # Outside of the app bundle, fonts and themes are installed here (see
++    # below), so Qt builds have to be told where to find them.
++    target_compile_definitions(garglk-common PRIVATE "GARGLK_CONFIG_DATADIR=\"${CMAKE_INSTALL_FULL_DATAROOTDIR}/gargoyle\"")
+ endif()
+ 
+ if(DEFAULT_SOUNDFONT)
+diff --git a/garglk/sysqt.cpp b/garglk/sysqt.cpp
+index 0c52bbb2..3e096bd0 100644
+--- a/garglk/sysqt.cpp
++++ b/garglk/sysqt.cpp
+@@ -1000,7 +1000,9 @@ std::vector<std::string> garglk::winthemedirs()
+     paths.push_back(QCoreApplication::applicationDirPath().toStdString() + "/themes");
+ #endif
+ 
+-#if GARGLK_CONFIG_APPIMAGE
++#if GARGLK_CONFIG_APPIMAGE || defined(__APPLE__)
++    // QStandardPaths doesn't know about these locations: AppImages keep
++    // their data next to the binary, and on macOS it ignores XDG_DATA_DIRS.
+     paths.push_back(Format("{}/themes", garglk::windatadir()));
+ #endif
+ 
+-- 
+2.56.0
+
diff --git a/pkgs/by-name/ga/gargoyle/package.nix b/pkgs/by-name/ga/gargoyle/package.nix
index 3852a29212ad..4c950606e191 100644
--- a/pkgs/by-name/ga/gargoyle/package.nix
+++ b/pkgs/by-name/ga/gargoyle/package.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
       patch = "ftbfs_gcc14.patch";
       hash = "sha256-eMx/RlUpq5Ez+1L8VZo40Y3h2ZKkqiQEmKTlkZRMXnI=";
     })
+    # Let the Qt interface find its fonts and themes on darwin
+    # https://github.com/garglk/garglk/pull/1047
+    ./macos-qt-datadir.patch
   ];
 
   postPatch = ''
