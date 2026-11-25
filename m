From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gargoyle: use the merged upstream patch for the macOS Qt data directory
Date: Wed, 25 Nov 2026 11:36:16 +0000
Message-ID: <593005.patch.b6b43104ac3a@nixpkgs.nixlore.dev>
In-Reply-To: <593005@nixpkgs.nixlore.dev>
References: <593005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593005/commits/b6b43104ac3a70d727b08465c5bf40ed8eb3562e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../ga/gargoyle/macos-qt-datadir.patch        | 44 -------------------
 pkgs/by-name/ga/gargoyle/package.nix          |  6 ++-
 2 files changed, 5 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/ga/gargoyle/macos-qt-datadir.patch

diff --git a/pkgs/by-name/ga/gargoyle/macos-qt-datadir.patch b/pkgs/by-name/ga/gargoyle/macos-qt-datadir.patch
deleted file mode 100644
index f2531c73817e..000000000000
--- a/pkgs/by-name/ga/gargoyle/macos-qt-datadir.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From a1b2c4b479ae545d857404197d2797b6ac7427ec Mon Sep 17 00:00:00 2001
-From: Rafael Ieda <git@ieda.me>
-Date: Sat, 21 Nov 2026 09:46:11 -0300
-Subject: [PATCH] macOS: Tell Qt builds outside the app bundle where data files
- are
-
----
- garglk/CMakeLists.txt | 4 ++++
- garglk/sysqt.cpp      | 4 +++-
- 2 files changed, 7 insertions(+), 1 deletion(-)
-
-diff --git a/garglk/CMakeLists.txt b/garglk/CMakeLists.txt
-index 5682cecc..5eb98615 100644
---- a/garglk/CMakeLists.txt
-+++ b/garglk/CMakeLists.txt
-@@ -135,6 +135,10 @@ warnings(garglk-common)
- if(UNIX AND NOT APPLE)
-     target_compile_definitions(garglk-common PRIVATE "GARGLKINI=\"${GARGLKINI}\"")
-     target_compile_definitions(garglk-common PRIVATE "GARGLK_CONFIG_DATADIR=\"${CMAKE_INSTALL_FULL_DATAROOTDIR}/gargoyle\"")
-+elseif(APPLE AND NOT DIST_INSTALL)
-+    # Outside of the app bundle, fonts and themes are installed here (see
-+    # below), so Qt builds have to be told where to find them.
-+    target_compile_definitions(garglk-common PRIVATE "GARGLK_CONFIG_DATADIR=\"${CMAKE_INSTALL_FULL_DATAROOTDIR}/gargoyle\"")
- endif()
- 
- if(DEFAULT_SOUNDFONT)
-diff --git a/garglk/sysqt.cpp b/garglk/sysqt.cpp
-index 0c52bbb2..3e096bd0 100644
---- a/garglk/sysqt.cpp
-+++ b/garglk/sysqt.cpp
-@@ -1000,7 +1000,9 @@ std::vector<std::string> garglk::winthemedirs()
-     paths.push_back(QCoreApplication::applicationDirPath().toStdString() + "/themes");
- #endif
- 
--#if GARGLK_CONFIG_APPIMAGE
-+#if GARGLK_CONFIG_APPIMAGE || defined(__APPLE__)
-+    // QStandardPaths doesn't know about these locations: AppImages keep
-+    // their data next to the binary, and on macOS it ignores XDG_DATA_DIRS.
-     paths.push_back(Format("{}/themes", garglk::windatadir()));
- #endif
- 
--- 
-2.56.0
-
diff --git a/pkgs/by-name/ga/gargoyle/package.nix b/pkgs/by-name/ga/gargoyle/package.nix
index fc0e99950749..2a23d914d5b8 100644
--- a/pkgs/by-name/ga/gargoyle/package.nix
+++ b/pkgs/by-name/ga/gargoyle/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   fetchDebianPatch,
   cmake,
   pkg-config,
@@ -38,7 +39,10 @@ stdenv.mkDerivation (finalAttrs: {
     })
     # Let the Qt interface find its fonts and themes on darwin
     # https://github.com/garglk/garglk/pull/1047
-    ./macos-qt-datadir.patch
+    (fetchpatch {
+      url = "https://github.com/garglk/garglk/commit/c47fed652273b4bf24a8443639883855bbc8a97d.patch";
+      hash = "sha256-F1JRCcCY+ZZUBBDwhxobTlFzeRjX+AeL3oxkwQYWzGQ=";
+    })
     # Backport of the fixes for CVE-2026-131873 and CVE-2026-131874 in the Plus interpreter,
     # which upstream fixed with a rewrite in https://github.com/garglk/garglk/pull/1041
     ./plus-cve-2026-131873-131874.patch
