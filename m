From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] transmission_4-qt6: rename to transmission_4-qt, drop -qt5
Date: Thu, 25 Jun 2026 19:25:37 +0000
Message-ID: <535369.patch.463548ce2975@nixpkgs.nixlore.dev>
In-Reply-To: <535369@nixpkgs.nixlore.dev>
References: <535369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535369/commits/463548ce29755ce844621ba393d8254df1d1f448
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transmission_4-qt/package.nix |  3 +++
 .../by-name/tr/transmission_4-qt5/package.nix |  3 ---
 .../by-name/tr/transmission_4-qt6/package.nix |  3 ---
 pkgs/by-name/tr/transmission_4/package.nix    | 22 +++++--------------
 4 files changed, 9 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/by-name/tr/transmission_4-qt/package.nix
 delete mode 100644 pkgs/by-name/tr/transmission_4-qt5/package.nix
 delete mode 100644 pkgs/by-name/tr/transmission_4-qt6/package.nix

diff --git a/pkgs/by-name/tr/transmission_4-qt/package.nix b/pkgs/by-name/tr/transmission_4-qt/package.nix
new file mode 100644
index 000000000000..daccb10ce1ab
--- /dev/null
+++ b/pkgs/by-name/tr/transmission_4-qt/package.nix
@@ -0,0 +1,3 @@
+{ transmission_4 }:
+
+transmission_4.override { enableQt = true; }
diff --git a/pkgs/by-name/tr/transmission_4-qt5/package.nix b/pkgs/by-name/tr/transmission_4-qt5/package.nix
deleted file mode 100644
index e3352cf2d08c..000000000000
--- a/pkgs/by-name/tr/transmission_4-qt5/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ transmission_4 }:
-
-transmission_4.override { enableQt5 = true; }
diff --git a/pkgs/by-name/tr/transmission_4-qt6/package.nix b/pkgs/by-name/tr/transmission_4-qt6/package.nix
deleted file mode 100644
index bee8183b5abe..000000000000
--- a/pkgs/by-name/tr/transmission_4-qt6/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ transmission_4 }:
-
-transmission_4.override { enableQt6 = true; }
diff --git a/pkgs/by-name/tr/transmission_4/package.nix b/pkgs/by-name/tr/transmission_4/package.nix
index cf520ab7091b..d7c171a163cb 100644
--- a/pkgs/by-name/tr/transmission_4/package.nix
+++ b/pkgs/by-name/tr/transmission_4/package.nix
@@ -29,10 +29,8 @@
   libpthread-stubs,
   libayatana-appindicator,
   wrapGAppsHook4,
-  enableQt5 ? false,
-  enableQt6 ? false,
+  enableQt ? false,
   enableMac ? false,
-  qt5,
   qt6Packages,
   nixosTests,
   enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
@@ -100,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeBool "ENABLE_DAEMON" enableDaemon)
     (cmakeBool "ENABLE_GTK" enableGTK4)
     (cmakeBool "ENABLE_MAC" enableMac)
-    (cmakeBool "ENABLE_QT" (enableQt5 || enableQt6))
+    (cmakeBool "ENABLE_QT" enableQt)
     (cmakeBool "INSTALL_LIB" installLib)
     (cmakeBool "RUN_CLANG_TIDY" false)
   ]
@@ -132,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace CMakeLists.txt \
       --replace-fail 'find_package(UtfCpp)' 'find_package(utf8cpp)'
   ''
-  + optionalString (stdenv.hostPlatform.isDarwin && (enableQt5 || enableQt6)) ''
+  + optionalString (stdenv.hostPlatform.isDarwin && enableQt) ''
     substituteInPlace qt/CMakeLists.txt \
       --replace-fail \
         'transmission::qt_impl)' \
@@ -145,8 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ]
   ++ optionals enableGTK4 [ wrapGAppsHook4 ]
-  ++ optionals enableQt5 [ qt5.wrapQtAppsHook ]
-  ++ optionals enableQt6 [ qt6Packages.wrapQtAppsHook ]
+  ++ optionals enableQt [ qt6Packages.wrapQtAppsHook ]
   ++ optionals enableMac [
     ibtool
     actool
@@ -171,14 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
     utf8cpp
     zlib
   ]
-  ++ optionals enableQt5 (
-    with qt5;
-    [
-      qttools
-      qtbase
-    ]
-  )
-  ++ optionals enableQt6 (
+  ++ optionals enableQt (
     with qt6Packages;
     [
       qttools
@@ -230,7 +220,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Fast, easy and free BitTorrent client";
     mainProgram =
-      if (enableQt5 || enableQt6) then
+      if enableQt then
         "transmission-qt"
       else if enableGTK4 then
         "transmission-gtk"
