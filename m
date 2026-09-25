From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quassel: migrate to Qt6, re-introduce KDE Frameworks support
Date: Fri, 25 Sep 2026 14:22:53 +0000
Message-ID: <566866.patch.d42fedaab7ae@nixpkgs.nixlore.dev>
In-Reply-To: <566866@nixpkgs.nixlore.dev>
References: <566866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566866/commits/d42fedaab7aeac0674ecc4f5ac43f55d6b9a44e7
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md |  2 ++
 pkgs/by-name/qu/quassel/package.nix  | 54 +++++++++++++++++++---------
 pkgs/top-level/all-packages.nix      |  5 +--
 3 files changed, 42 insertions(+), 19 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 36f2eda94a47..030b7c1ed84b 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -279,6 +279,8 @@
 
 - The fwts efi-runtime kernel module was removed.
 
+- `quassel` (and by extension `quasselClient` and `quasselDaemon`) have been updated to the Qt6/KF6 migration branch.
+
 - `nextcloud35`: Added for the Nextcloud 35 major release.
 
   See https://nextcloud.com/blog/nextcloud-hub26-summer/ for more details on the new major version.
diff --git a/pkgs/by-name/qu/quassel/package.nix b/pkgs/by-name/qu/quassel/package.nix
index 9b5fc2106203..7386d260aeed 100644
--- a/pkgs/by-name/qu/quassel/package.nix
+++ b/pkgs/by-name/qu/quassel/package.nix
@@ -2,8 +2,9 @@
   monolithic ? true, # build monolithic Quassel
   enableDaemon ? false, # build Quassel daemon
   client ? false, # build Quassel client
-  tag ? "-kf5", # tag added to the package name
+  tag ? "", # tag added to the package name
   static ? false, # link statically
+  withKDE ? stdenv.hostPlatform.isLinux, # enable KDE integration
 
   lib,
   stdenv,
@@ -13,9 +14,11 @@
   dconf,
   boost,
   zlib,
-  libdbusmenu,
-  libsForQt5,
   openldap,
+
+  qt6,
+  qt6Packages,
+  kdePackages,
 }:
 
 let
@@ -25,20 +28,23 @@ in
 
 assert monolithic -> !client && !enableDaemon;
 assert client || enableDaemon -> !monolithic;
+assert !buildClient -> !withKDE; # KDE is used by the client only
 
 let
   edf = flag: feature: [ ("-D" + feature + (if flag then "=ON" else "=OFF")) ];
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "quassel${tag}";
-  version = "0.14.0";
+  version = "0.14.0-unstable-2026-08-09";
 
   src = fetchFromGitHub {
     owner = "quassel";
     repo = "quassel";
-    rev = version;
-    sha256 = "sha256-eulhNcyCmy9ryietOhT2yVJeJH+MMZRbTUo2XuTy9qU=";
+    rev = "15e764d9bb836f13283be80c8135936f6a1cac72"; # https://github.com/quassel/quassel/pull/631
+    sha256 = "sha256-Ogf2zv6SKnn+UwQ2meDYTk7axYkWTdnKqUhbJVMUBbo=";
+    # i18n repo
+    fetchSubmodules = true;
   };
 
   # Prevent ``undefined reference to `qt_version_tag''' in SSL check
@@ -48,36 +54,50 @@ stdenv.mkDerivation rec {
     cmake
     makeWrapper
   ]
-  ++ lib.optional buildClient libsForQt5.wrapQtAppsHook;
+  ++ lib.optionals buildClient [
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+
   buildInputs = [
-    libsForQt5.qtbase
+    qt6.qtbase
+    qt6.qt5compat
     boost
     zlib
   ]
   ++ lib.optionals buildCore [
-    libsForQt5.qtscript
-    libsForQt5.qca-qt5
+    qt6Packages.qca
     openldap
   ]
   ++ lib.optionals buildClient [
-    libdbusmenu
+    qt6.qtwebengine
+    qt6.qtmultimedia
+  ]
+  ++ lib.optionals (buildClient && withKDE) [
+    kdePackages.extra-cmake-modules
+    kdePackages.knotifications
+    kdePackages.knotifyconfig
+    kdePackages.sonnet
+    kdePackages.ktextwidgets
+    kdePackages.kwidgetsaddons
+    kdePackages.kxmlgui
   ];
 
   cmakeFlags = [
     "-DEMBED_DATA=OFF"
-    "-DUSE_QT5=ON"
   ]
   ++ edf static "STATIC"
   ++ edf monolithic "WANT_MONO"
   ++ edf enableDaemon "WANT_CORE"
   ++ edf enableDaemon "WITH_LDAP"
-  ++ edf client "WANT_QTCLIENT";
+  ++ edf client "WANT_QTCLIENT"
+  ++ edf withKDE "WITH_KDE";
 
   dontWrapQtApps = true;
 
   postFixup =
     lib.optionalString enableDaemon ''
-      wrapProgram "$out/bin/quasselcore" --suffix PATH : "${libsForQt5.qtbase.bin}/bin"
+      wrapProgram "$out/bin/quasselcore" --suffix PATH : "${qt6.qtbase}/bin"
     ''
     + lib.optionalString buildClient ''
       wrapQtApp "$out/bin/quassel${lib.optionalString client "client"}" \
@@ -92,7 +112,7 @@ stdenv.mkDerivation rec {
       meaning that one (or multiple) client(s) can attach to
       and detach from a central core -- much like the popular
       combination of screen and a text-based IRC client such
-      as WeeChat, but graphical (based on Qt4/KDE4 or Qt5/KF5).
+      as WeeChat, but graphical (based on Qt/KF).
     '';
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ ninelore ];
@@ -103,6 +123,6 @@ stdenv.mkDerivation rec {
         "quasselclient"
       else
         "quasselcore";
-    inherit (libsForQt5.qtbase.meta) platforms;
+    inherit (qt6.qtbase.meta) platforms;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa34cee341ef..374dc64972dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8975,13 +8975,14 @@ with pkgs;
   quasselClient = quassel.override {
     monolithic = false;
     client = true;
-    tag = "-client-qt5";
+    tag = "-client";
   };
 
   quasselDaemon = quassel.override {
     monolithic = false;
     enableDaemon = true;
-    tag = "-daemon-qt5";
+    withKDE = false;
+    tag = "-daemon";
   };
 
   quodlibet = callPackage ../applications/audio/quodlibet {
