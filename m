From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] sierra-breeze-enhanced: rename from qt6Packages.sierra-breeze-enhanced
Date: Thu, 04 Jun 2026 22:19:42 +0000
Message-ID: <528151.patch.c27d954df927@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151/commits/c27d954df9278611d182d2a6a8d339bf93a133a8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../si/sierra-breeze-enhanced/package.nix     | 47 ++++++++++++++++++
 .../sierra-breeze-enhanced/default.nix        | 49 -------------------
 pkgs/top-level/aliases.nix                    |  2 -
 pkgs/top-level/qt6-packages.nix               |  7 ++-
 4 files changed, 50 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/si/sierra-breeze-enhanced/package.nix
 delete mode 100644 pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix

diff --git a/pkgs/by-name/si/sierra-breeze-enhanced/package.nix b/pkgs/by-name/si/sierra-breeze-enhanced/package.nix
new file mode 100644
index 000000000000..0f76ba1258b0
--- /dev/null
+++ b/pkgs/by-name/si/sierra-breeze-enhanced/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+  lib,
+  fetchpatch2,
+}:
+stdenv.mkDerivation rec {
+  pname = "sierra-breeze-enhanced";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "kupiqu";
+    repo = "SierraBreezeEnhanced";
+    rev = if version == "2.1.1" then "V.2.1.1" else "V${version}";
+    hash = "sha256-7mQnJCQr/zm9zEdg2JPr7jQn8uajyCXvyYRQZWxG+Q8=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/kupiqu/SierraBreezeEnhanced/pull/155.patch";
+      hash = "sha256-taj7AqiewiUU4wOTKPgfvua0rDuQ8ssH+/maxz/A3G8=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    kdePackages.wrapQtAppsHook
+  ];
+  buildInputs = [ kdePackages.kwin ];
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=$out"
+    "-DBUILD_TESTING=OFF"
+    "-DKDE_INSTALL_USE_QT_SYS_PATHS=ON"
+  ];
+
+  meta = {
+    description = "OSX-like window decoration for KDE Plasma written in C++";
+    homepage = "https://github.com/kupiqu/SierraBreezeEnhanced";
+    changelog = "https://github.com/kupiqu/SierraBreezeEnhanced/releases/tag/V${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ A1ca7raz ];
+  };
+}
diff --git a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
deleted file mode 100644
index 9b0a0e6d7a36..000000000000
--- a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  wrapQtAppsHook,
-  kwin,
-  lib,
-  fetchpatch2,
-}:
-stdenv.mkDerivation rec {
-  pname = "sierra-breeze-enhanced";
-  version = "2.1.1";
-
-  src = fetchFromGitHub {
-    owner = "kupiqu";
-    repo = "SierraBreezeEnhanced";
-    rev = if version == "2.1.1" then "V.2.1.1" else "V${version}";
-    hash = "sha256-7mQnJCQr/zm9zEdg2JPr7jQn8uajyCXvyYRQZWxG+Q8=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/kupiqu/SierraBreezeEnhanced/pull/155.patch";
-      hash = "sha256-taj7AqiewiUU4wOTKPgfvua0rDuQ8ssH+/maxz/A3G8=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-  buildInputs = [ kwin ];
-
-  cmakeFlags = [
-    "-DCMAKE_INSTALL_PREFIX=$out"
-    "-DBUILD_TESTING=OFF"
-    "-DKDE_INSTALL_USE_QT_SYS_PATHS=ON"
-  ];
-
-  meta = {
-    description = "OSX-like window decoration for KDE Plasma written in C++";
-    homepage = "https://github.com/kupiqu/SierraBreezeEnhanced";
-    changelog = "https://github.com/kupiqu/SierraBreezeEnhanced/releases/tag/V${version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ A1ca7raz ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c3fa9549a6b0..56090f4698b5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -181,7 +181,6 @@ let
     "qmlkonsole"
     "rocs"
     "shelf"
-    "sierra-breeze-enhanced"
     "soundkonverter"
     "station"
     "telly-skout"
@@ -2459,7 +2458,6 @@ mapAliases {
   sic-image-cli = warnAlias "'sic-image-cli' has been renamed to 'imagineer'" imagineer; # Added 2026-03-29
   sickgear = throw "'sickgear' has been removed from Nixpkgs due to security concerns. See https://github.com/NixOS/nixpkgs/issues/560697 for details."; # Added 2026-09-13
   siduck76-st = throw "'siduck76-st' has been renamed to/replaced by 'st-snazzy'"; # Converted to throw 2025-10-27
-  sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   sierra-gtk-theme = throw "'sierra-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   signal-desktop-bin = throw "'signal-desktop-bin' has been replaced by 'signal-desktop' which is built from source"; # Added 2026-03-02
   signal-desktop-source = throw "'signal-desktop-source' has been renamed to/replaced by 'signal-desktop'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 5452269dc041..ef44c682d664 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -144,10 +144,6 @@ makeScopeWithSplicing' {
       sddm-unwrapped = callPackage ../applications/display-managers/sddm/unwrapped.nix { };
       sddm = callPackage ../applications/display-managers/sddm { };
 
-      sierra-breeze-enhanced =
-        kdePackages.callPackage ../data/themes/kwin-decorations/sierra-breeze-enhanced
-          { };
-
       signond = callPackage ../development/libraries/signond { };
 
       timed = callPackage ../applications/system/timed { };
@@ -164,6 +160,9 @@ makeScopeWithSplicing' {
       kquickimageedit = throw ''
         'qt6Packages.kquickimageedit' has been replaced by 'kdePackages.kquickimageeditor'.
       ''; # Added 2026-11-01
+      sierra-breeze-enhanced = throw ''
+        'qt6Packages.sierra-breeze-enhanced' has been replaced by top-level 'sierra-breeze-enhanced'
+      ''; # Added 2026-11-01
       qt6gtk2 = throw "'qt6Packages.qt6gtk2' has been removed, as it relies on gtk2 libraries"; # Added 2026-09-21
       qwlroots = throw ''
         'qt6Packages.qwlroots' has been removed because it has been merged into treeland upstream.
