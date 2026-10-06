From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] WIP lomiri.lomiri-indicator-datetime: Switch to Qt6
Date: Tue, 06 Oct 2026 17:47:59 +0000
Message-ID: <570955.patch.890f1df3171a@nixpkgs.nixlore.dev>
In-Reply-To: <570955@nixpkgs.nixlore.dev>
References: <570955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570955/commits/890f1df3171ac227930e5eb53ae76c2f561432fd
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmergable as-is, breaks LSS & Lomiri (mixing Qt5 & Qt6 deps). Prolly needs to stay Qt5+Qt6 for awhile...
---
 .../ay/ayatana-indicator-datetime/package.nix | 44 ++++++++++++-------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
index 5837d6c2e669..0c8bc44f68f3 100644
--- a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
@@ -19,9 +19,9 @@
   libical,
   mkcal,
   libnotify,
-  libsForQt5,
+  qt6Packages,
   libuuid,
-  lomiri,
+  lomiri-qt6,
   pkg-config,
   properties-cpp,
   python3,
@@ -46,17 +46,25 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-zjAQjd5kFho8YfcoWRGbQbzzAJT0id5nh7zQoZXB1Uk=";
   };
 
-  postPatch = ''
+  postPatch =
     # Override systemd prefix
-    substituteInPlace data/CMakeLists.txt \
-      --replace-fail 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir)' 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir DEFINE_VARIABLES prefix=''${CMAKE_INSTALL_PREFIX})' \
-      --replace-fail 'XDG_AUTOSTART_DIR "/etc' 'XDG_AUTOSTART_DIR "''${CMAKE_INSTALL_FULL_SYSCONFDIR}'
-  ''
-  + lib.optionalString enableLomiriFeatures ''
+    ''
+      substituteInPlace data/CMakeLists.txt \
+        --replace-fail 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir)' 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir DEFINE_VARIABLES prefix=''${CMAKE_INSTALL_PREFIX})' \
+        --replace-fail 'XDG_AUTOSTART_DIR "/etc' 'XDG_AUTOSTART_DIR "''${CMAKE_INSTALL_FULL_SYSCONFDIR}'
+    ''
+    # *Have* to use KF6
     # Looking for Lomiri schemas for code generation
-    substituteInPlace src/CMakeLists.txt \
-      --replace-fail '/usr/share/accountsservice' '${lomiri.lomiri-schemas}/share/accountsservice'
-  '';
+    + lib.optionalString enableLomiriFeatures ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'libmkcal-qt5' 'libmkcal-qt6'
+
+      substituteInPlace CMakeLists.txt src/CMakeLists.txt \
+        --replace-fail 'KF5' 'KF6'
+
+      substituteInPlace src/CMakeLists.txt \
+        --replace-fail '/usr/share/accountsservice' '${lomiri-qt6.lomiri-schemas}/share/accountsservice'
+    '';
 
   strictDeps = true;
 
@@ -68,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
   ]
   ++ lib.optionals enableLomiriFeatures [
-    libsForQt5.wrapQtAppsHook
+    qt6Packages.wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -86,21 +94,23 @@ stdenv.mkDerivation (finalAttrs: {
     gst-plugins-base
     gst-plugins-good
   ])
-  ++ (with lomiri; [
+  ++ (with lomiri-qt6; [
     cmake-extras
   ])
   ++ (
     if enableLomiriFeatures then
       (
         [
-          kdePackages.extra-cmake-modules
           mkcal
         ]
-        ++ (with libsForQt5; [
-          __internalKF5.kcalendarcore
+        ++ (with kdePackages; [
+          extra-cmake-modules
+          kcalendarcore
+        ])
+        ++ (with qt6Packages; [
           qtbase
         ])
-        ++ (with lomiri; [
+        ++ (with lomiri-qt6; [
           lomiri-schemas
           lomiri-sounds
           lomiri-url-dispatcher
