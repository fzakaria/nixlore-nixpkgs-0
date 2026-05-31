From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grantlee: migrate to pkgs/by-name
Date: Sun, 31 May 2026 13:16:49 +0000
Message-ID: <526364.patch.be6da99b16b9@nixpkgs.nixlore.dev>
In-Reply-To: <526364@nixpkgs.nixlore.dev>
References: <526364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526364/commits/be6da99b16b9575cf39c1e861828c5ab89752686
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ee83677f83fef57cc4b06846ff64c739fd4b533)
---
 .../gr/grantlee/grantlee-nix-profiles.patch   | 19 +++++
 .../grantlee-no-canonicalize-filepath.patch   | 27 +++++++
 pkgs/by-name/gr/grantlee/package.nix          | 70 +++++++++++++++++++
 pkgs/by-name/gr/grantlee/setup-hook.sh        | 13 ++++
 .../libraries/grantlee/5/default.nix          | 68 ------------------
 .../grantlee/5/grantlee-nix-profiles.patch    | 19 -----
 .../5/grantlee-no-canonicalize-filepath.patch | 27 -------
 .../libraries/grantlee/5/setup-hook.sh        | 13 ----
 .../libraries/grantlee/default.nix            | 38 ----------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/qt5-packages.nix               |  2 +-
 11 files changed, 130 insertions(+), 168 deletions(-)
 create mode 100644 pkgs/by-name/gr/grantlee/grantlee-nix-profiles.patch
 create mode 100644 pkgs/by-name/gr/grantlee/grantlee-no-canonicalize-filepath.patch
 create mode 100644 pkgs/by-name/gr/grantlee/package.nix
 create mode 100644 pkgs/by-name/gr/grantlee/setup-hook.sh
 delete mode 100644 pkgs/development/libraries/grantlee/5/default.nix
 delete mode 100644 pkgs/development/libraries/grantlee/5/grantlee-nix-profiles.patch
 delete mode 100644 pkgs/development/libraries/grantlee/5/grantlee-no-canonicalize-filepath.patch
 delete mode 100644 pkgs/development/libraries/grantlee/5/setup-hook.sh
 delete mode 100644 pkgs/development/libraries/grantlee/default.nix

diff --git a/pkgs/by-name/gr/grantlee/grantlee-nix-profiles.patch b/pkgs/by-name/gr/grantlee/grantlee-nix-profiles.patch
new file mode 100644
index 000000000000..f6c13dbd6d55
--- /dev/null
+++ b/pkgs/by-name/gr/grantlee/grantlee-nix-profiles.patch
@@ -0,0 +1,19 @@
+Index: grantlee-5.1.0/templates/lib/engine.cpp
+===================================================================
+--- grantlee-5.1.0.orig/templates/lib/engine.cpp
++++ grantlee-5.1.0/templates/lib/engine.cpp
+@@ -48,6 +48,14 @@ Engine::Engine(QObject *parent)
+ 
+   d_ptr->m_pluginDirs = QCoreApplication::instance()->libraryPaths();
+   d_ptr->m_pluginDirs << QString::fromLocal8Bit(GRANTLEE_PLUGIN_PATH);
++
++  // Add library paths derived from NIX_PROFILES.
++  const QByteArrayList profiles = qgetenv("NIX_PROFILES").split(' ');
++  for (const QByteArray &profile: profiles) {
++    if (!profile.isEmpty()) {
++      d_ptr->m_pluginDirs << (QFile::decodeName(profile) + QStringLiteral("/lib"));
++    }
++  }
+ }
+ 
+ Engine::~Engine()
diff --git a/pkgs/by-name/gr/grantlee/grantlee-no-canonicalize-filepath.patch b/pkgs/by-name/gr/grantlee/grantlee-no-canonicalize-filepath.patch
new file mode 100644
index 000000000000..b29911bcfcdb
--- /dev/null
+++ b/pkgs/by-name/gr/grantlee/grantlee-no-canonicalize-filepath.patch
@@ -0,0 +1,27 @@
+Index: grantlee-5.1.0/templates/lib/templateloader.cpp
+===================================================================
+--- grantlee-5.1.0.orig/templates/lib/templateloader.cpp
++++ grantlee-5.1.0/templates/lib/templateloader.cpp
+@@ -142,10 +142,6 @@ Template FileSystemTemplateLoader::loadByName(const QString &fileName,
+                      + QLatin1Char('/') + fileName);
+     const QFileInfo fi(file);
+
+-    if (file.exists()
+-        && !fi.canonicalFilePath().contains(
+-            QDir(d->m_templateDirs.at(i)).canonicalPath()))
+-      return {};
+     ++i;
+   }
+
+@@ -173,11 +169,6 @@ FileSystemTemplateLoader::getMediaUri(co
+                      + QLatin1Char('/') + fileName);
+ 
+     const QFileInfo fi(file);
+-    if (!fi.canonicalFilePath().contains(
+-            QDir(d->m_templateDirs.at(i)).canonicalPath())) {
+-      ++i;
+-      continue;
+-    }
+ 
+     if (file.exists()) {
+       auto path = fi.absoluteFilePath();
diff --git a/pkgs/by-name/gr/grantlee/package.nix b/pkgs/by-name/gr/grantlee/package.nix
new file mode 100644
index 000000000000..a32612b986e7
--- /dev/null
+++ b/pkgs/by-name/gr/grantlee/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt5,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "grantlee";
+  version = "5.3.1";
+  grantleePluginPrefix = "lib/grantlee/${lib.versions.majorMinor version}";
+
+  src = fetchFromGitHub {
+    owner = "steveire";
+    repo = "grantlee";
+    rev = "v${version}";
+    sha256 = "sha256-enP7b6A7Ndew2LJH569fN3IgPu2/KL5rCmU/jmKb9sY=";
+  };
+
+  buildInputs = [
+    qt5.qtbase
+    qt5.qtscript
+  ];
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+
+  patches = [
+    ./grantlee-nix-profiles.patch
+    ./grantlee-no-canonicalize-filepath.patch
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+  postFixup =
+    # Disabuse CMake of the notion that libraries are in $dev
+    ''
+      for way in release debug; do
+          cmake="$dev/lib/cmake/Grantlee5/GrantleeTargets-$way.cmake"
+          if [ -f "$cmake" ]; then
+              sed -i "$cmake" -e "s|\''${_IMPORT_PREFIX}|$out|"
+          fi
+      done
+    '';
+
+  setupHook = ./setup-hook.sh;
+
+  doCheck = false; # fails all the tests (ctest)
+
+  meta = {
+    description = "Qt5 port of Django template system";
+    longDescription = ''
+      Grantlee is a plugin based String Template system written using the Qt
+      framework. The goals of the project are to make it easier for application
+      developers to separate the structure of documents from the data they
+      contain, opening the door for theming.
+
+      The syntax is intended to follow the syntax of the Django template system,
+      and the design of Django is reused in Grantlee.'';
+
+    homepage = "https://github.com/steveire/grantlee";
+    maintainers = [ lib.maintainers.ttuegel ];
+    license = lib.licenses.lgpl21;
+    inherit (qt5.qtbase.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/gr/grantlee/setup-hook.sh b/pkgs/by-name/gr/grantlee/setup-hook.sh
new file mode 100644
index 000000000000..1f57c38eb89a
--- /dev/null
+++ b/pkgs/by-name/gr/grantlee/setup-hook.sh
@@ -0,0 +1,13 @@
+grantleePluginPrefix=@grantleePluginPrefix@
+
+providesGrantleeRuntime() {
+    [ -d "$1/$grantleePluginPrefix" ]
+}
+
+_grantleeEnvHook() {
+    if providesGrantleeRuntime "$1"; then
+        appendToVar propagatedBuildInputs "$1"
+        appendToVar propagatedUserEnvPkgs "$1"
+    fi
+}
+addEnvHooks "$hostOffset" _grantleeEnvHook
diff --git a/pkgs/development/libraries/grantlee/5/default.nix b/pkgs/development/libraries/grantlee/5/default.nix
deleted file mode 100644
index b0818c670a05..000000000000
--- a/pkgs/development/libraries/grantlee/5/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-  qtbase,
-  qtscript,
-  cmake,
-}:
-
-mkDerivation rec {
-  pname = "grantlee";
-  version = "5.3.1";
-  grantleePluginPrefix = "lib/grantlee/${lib.versions.majorMinor version}";
-
-  src = fetchFromGitHub {
-    owner = "steveire";
-    repo = "grantlee";
-    rev = "v${version}";
-    sha256 = "sha256-enP7b6A7Ndew2LJH569fN3IgPu2/KL5rCmU/jmKb9sY=";
-  };
-
-  buildInputs = [
-    qtbase
-    qtscript
-  ];
-  nativeBuildInputs = [ cmake ];
-
-  patches = [
-    ./grantlee-nix-profiles.patch
-    ./grantlee-no-canonicalize-filepath.patch
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-  postFixup =
-    # Disabuse CMake of the notion that libraries are in $dev
-    ''
-      for way in release debug; do
-          cmake="$dev/lib/cmake/Grantlee5/GrantleeTargets-$way.cmake"
-          if [ -f "$cmake" ]; then
-              sed -i "$cmake" -e "s|\''${_IMPORT_PREFIX}|$out|"
-          fi
-      done
-    '';
-
-  setupHook = ./setup-hook.sh;
-
-  doCheck = false; # fails all the tests (ctest)
-
-  meta = {
-    description = "Qt5 port of Django template system";
-    longDescription = ''
-      Grantlee is a plugin based String Template system written using the Qt
-      framework. The goals of the project are to make it easier for application
-      developers to separate the structure of documents from the data they
-      contain, opening the door for theming.
-
-      The syntax is intended to follow the syntax of the Django template system,
-      and the design of Django is reused in Grantlee.'';
-
-    homepage = "https://github.com/steveire/grantlee";
-    maintainers = [ lib.maintainers.ttuegel ];
-    license = lib.licenses.lgpl21;
-    inherit (qtbase.meta) platforms;
-  };
-}
diff --git a/pkgs/development/libraries/grantlee/5/grantlee-nix-profiles.patch b/pkgs/development/libraries/grantlee/5/grantlee-nix-profiles.patch
deleted file mode 100644
index f6c13dbd6d55..000000000000
--- a/pkgs/development/libraries/grantlee/5/grantlee-nix-profiles.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-Index: grantlee-5.1.0/templates/lib/engine.cpp
-===================================================================
---- grantlee-5.1.0.orig/templates/lib/engine.cpp
-+++ grantlee-5.1.0/templates/lib/engine.cpp
-@@ -48,6 +48,14 @@ Engine::Engine(QObject *parent)
- 
-   d_ptr->m_pluginDirs = QCoreApplication::instance()->libraryPaths();
-   d_ptr->m_pluginDirs << QString::fromLocal8Bit(GRANTLEE_PLUGIN_PATH);
-+
-+  // Add library paths derived from NIX_PROFILES.
-+  const QByteArrayList profiles = qgetenv("NIX_PROFILES").split(' ');
-+  for (const QByteArray &profile: profiles) {
-+    if (!profile.isEmpty()) {
-+      d_ptr->m_pluginDirs << (QFile::decodeName(profile) + QStringLiteral("/lib"));
-+    }
-+  }
- }
- 
- Engine::~Engine()
diff --git a/pkgs/development/libraries/grantlee/5/grantlee-no-canonicalize-filepath.patch b/pkgs/development/libraries/grantlee/5/grantlee-no-canonicalize-filepath.patch
deleted file mode 100644
index b29911bcfcdb..000000000000
--- a/pkgs/development/libraries/grantlee/5/grantlee-no-canonicalize-filepath.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-Index: grantlee-5.1.0/templates/lib/templateloader.cpp
-===================================================================
---- grantlee-5.1.0.orig/templates/lib/templateloader.cpp
-+++ grantlee-5.1.0/templates/lib/templateloader.cpp
-@@ -142,10 +142,6 @@ Template FileSystemTemplateLoader::loadByName(const QString &fileName,
-                      + QLatin1Char('/') + fileName);
-     const QFileInfo fi(file);
-
--    if (file.exists()
--        && !fi.canonicalFilePath().contains(
--            QDir(d->m_templateDirs.at(i)).canonicalPath()))
--      return {};
-     ++i;
-   }
-
-@@ -173,11 +169,6 @@ FileSystemTemplateLoader::getMediaUri(co
-                      + QLatin1Char('/') + fileName);
- 
-     const QFileInfo fi(file);
--    if (!fi.canonicalFilePath().contains(
--            QDir(d->m_templateDirs.at(i)).canonicalPath())) {
--      ++i;
--      continue;
--    }
- 
-     if (file.exists()) {
-       auto path = fi.absoluteFilePath();
diff --git a/pkgs/development/libraries/grantlee/5/setup-hook.sh b/pkgs/development/libraries/grantlee/5/setup-hook.sh
deleted file mode 100644
index 1f57c38eb89a..000000000000
--- a/pkgs/development/libraries/grantlee/5/setup-hook.sh
+++ /dev/null
@@ -1,13 +0,0 @@
-grantleePluginPrefix=@grantleePluginPrefix@
-
-providesGrantleeRuntime() {
-    [ -d "$1/$grantleePluginPrefix" ]
-}
-
-_grantleeEnvHook() {
-    if providesGrantleeRuntime "$1"; then
-        appendToVar propagatedBuildInputs "$1"
-        appendToVar propagatedUserEnvPkgs "$1"
-    fi
-}
-addEnvHooks "$hostOffset" _grantleeEnvHook
diff --git a/pkgs/development/libraries/grantlee/default.nix b/pkgs/development/libraries/grantlee/default.nix
deleted file mode 100644
index 2704d3a718f5..000000000000
--- a/pkgs/development/libraries/grantlee/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  qtbase,
-  cmake,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "grantlee";
-  version = "5.3.1";
-
-  src = fetchFromGitHub {
-    owner = "steveire";
-    repo = "grantlee";
-    rev = "v${version}";
-    hash = "sha256-enP7b6A7Ndew2LJH569fN3IgPu2/KL5rCmU/jmKb9sY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-  buildInputs = [ qtbase ];
-
-  meta = {
-    description = "Libraries for text templating with Qt";
-    longDescription = ''
-      Grantlee is a set of Free Software libraries written using the Qt framework. Currently two libraries are shipped with Grantlee: Grantlee Templates and Grantlee TextDocument.
-      The goal of Grantlee Templates is to make it easier for application developers to separate the structure of documents from the data they contain, opening the door for theming and advanced generation of other text such as code.
-      The syntax uses the syntax of the Django template system, and the core design of Django is reused in Grantlee.
-    '';
-
-    homepage = "https://github.com/steveire/grantlee";
-    license = lib.licenses.lgpl21Plus;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f50f8769c34e..24b482540c65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6247,8 +6247,6 @@ with pkgs;
 
   gst_all_1 = recurseIntoAttrs (callPackage ../development/libraries/gstreamer { });
 
-  grantlee = libsForQt5.callPackage ../development/libraries/grantlee { };
-
   glirc = haskell.lib.compose.justStaticExecutables haskellPackages.glirc;
 
   # Not moved to aliases while we decide if we should split the package again.
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 351bae3541fa..d149e8cf82da 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -74,7 +74,7 @@ makeScopeWithSplicing' {
 
         qgpgme = callPackage ../development/libraries/qgpgme { };
 
-        grantlee = callPackage ../development/libraries/grantlee/5 { };
+        grantlee = pkgs.grantlee;
 
         herqq = callPackage ../by-name/he/herqq/package.nix { };
 
