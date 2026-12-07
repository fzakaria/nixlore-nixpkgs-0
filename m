From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate: use GitHub for gitUpdater, git.mate-desktop.org is gone
Date: Mon, 07 Dec 2026 19:17:19 +0000
Message-ID: <598891.patch.d879f90266d0@nixpkgs.nixlore.dev>
In-Reply-To: <598891@nixpkgs.nixlore.dev>
References: <598891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598891/commits/d879f90266d00eea0c0a975d54021cf0d89a0438
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git.mate-desktop.org host no longer exists, so gitUpdater found no tags. Point the updater url of 23 MATE packages at the mirrors on https://github.com/mate-desktop, whose v-prefixed tags match the existing rev-prefix. Only passthru.updateScript changes; src and derivations are unchanged.

Assisted-by: Claude Code
---
 pkgs/by-name/ca/caja-dropbox/package.nix             | 2 +-
 pkgs/by-name/ca/caja-extensions/package.nix          | 2 +-
 pkgs/by-name/ca/caja/package.nix                     | 2 +-
 pkgs/by-name/li/libmatemixer/package.nix             | 2 +-
 pkgs/by-name/li/libmateweather/package.nix           | 2 +-
 pkgs/by-name/ma/mate-applets/package.nix             | 2 +-
 pkgs/by-name/ma/mate-backgrounds/package.nix         | 2 +-
 pkgs/by-name/ma/mate-calc/package.nix                | 2 +-
 pkgs/by-name/ma/mate-common/package.nix              | 2 +-
 pkgs/by-name/ma/mate-control-center/package.nix      | 2 +-
 pkgs/by-name/ma/mate-desktop/package.nix             | 2 +-
 pkgs/by-name/ma/mate-icon-theme/package.nix          | 2 +-
 pkgs/by-name/ma/mate-menus/package.nix               | 2 +-
 pkgs/by-name/ma/mate-netbook/package.nix             | 2 +-
 pkgs/by-name/ma/mate-notification-daemon/package.nix | 2 +-
 pkgs/by-name/ma/mate-polkit/package.nix              | 2 +-
 pkgs/by-name/ma/mate-power-manager/package.nix       | 2 +-
 pkgs/by-name/ma/mate-sensors-applet/package.nix      | 2 +-
 pkgs/by-name/ma/mate-settings-daemon/package.nix     | 2 +-
 pkgs/by-name/ma/mate-user-guide/package.nix          | 2 +-
 pkgs/by-name/ma/mate-user-share/package.nix          | 2 +-
 pkgs/by-name/mo/mozo/package.nix                     | 2 +-
 pkgs/by-name/py/python-caja/package.nix              | 2 +-
 23 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ca/caja-dropbox/package.nix b/pkgs/by-name/ca/caja-dropbox/package.nix
index e6e999fad8ff..3d4b39aee8d7 100644
--- a/pkgs/by-name/ca/caja-dropbox/package.nix
+++ b/pkgs/by-name/ca/caja-dropbox/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/caja-dropbox";
+    url = "https://github.com/mate-desktop/caja-dropbox";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ca/caja-extensions/package.nix b/pkgs/by-name/ca/caja-extensions/package.nix
index 1f1b13e5f8d8..530917e2ad83 100644
--- a/pkgs/by-name/ca/caja-extensions/package.nix
+++ b/pkgs/by-name/ca/caja-extensions/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/caja-extensions";
+    url = "https://github.com/mate-desktop/caja-extensions";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ca/caja/package.nix b/pkgs/by-name/ca/caja/package.nix
index 463677b7a9ed..475381dd62cc 100644
--- a/pkgs/by-name/ca/caja/package.nix
+++ b/pkgs/by-name/ca/caja/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/caja";
+    url = "https://github.com/mate-desktop/caja";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/li/libmatemixer/package.nix b/pkgs/by-name/li/libmatemixer/package.nix
index b0d00693b6f5..146b686d8a5c 100644
--- a/pkgs/by-name/li/libmatemixer/package.nix
+++ b/pkgs/by-name/li/libmatemixer/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/libmatemixer";
+    url = "https://github.com/mate-desktop/libmatemixer";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/li/libmateweather/package.nix b/pkgs/by-name/li/libmateweather/package.nix
index 3fbcd6fd0faa..1c906cbd7b22 100644
--- a/pkgs/by-name/li/libmateweather/package.nix
+++ b/pkgs/by-name/li/libmateweather/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/libmateweather";
+    url = "https://github.com/mate-desktop/libmateweather";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-applets/package.nix b/pkgs/by-name/ma/mate-applets/package.nix
index e612960e63ed..f80491343966 100644
--- a/pkgs/by-name/ma/mate-applets/package.nix
+++ b/pkgs/by-name/ma/mate-applets/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-applets";
+    url = "https://github.com/mate-desktop/mate-applets";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-backgrounds/package.nix b/pkgs/by-name/ma/mate-backgrounds/package.nix
index 60490d8063a8..a61e162527e7 100644
--- a/pkgs/by-name/ma/mate-backgrounds/package.nix
+++ b/pkgs/by-name/ma/mate-backgrounds/package.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-backgrounds";
+    url = "https://github.com/mate-desktop/mate-backgrounds";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-calc/package.nix b/pkgs/by-name/ma/mate-calc/package.nix
index 91f18026e381..6e952f71d394 100644
--- a/pkgs/by-name/ma/mate-calc/package.nix
+++ b/pkgs/by-name/ma/mate-calc/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-calc";
+    url = "https://github.com/mate-desktop/mate-calc";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-common/package.nix b/pkgs/by-name/ma/mate-common/package.nix
index 9d0a13a84cc9..0a736db74f6d 100644
--- a/pkgs/by-name/ma/mate-common/package.nix
+++ b/pkgs/by-name/ma/mate-common/package.nix
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-common";
+    url = "https://github.com/mate-desktop/mate-common";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-control-center/package.nix b/pkgs/by-name/ma/mate-control-center/package.nix
index 642b05ba8bca..56a191f40aef 100644
--- a/pkgs/by-name/ma/mate-control-center/package.nix
+++ b/pkgs/by-name/ma/mate-control-center/package.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-control-center";
+    url = "https://github.com/mate-desktop/mate-control-center";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-desktop/package.nix b/pkgs/by-name/ma/mate-desktop/package.nix
index 085ed1d72db0..21025d3cb969 100644
--- a/pkgs/by-name/ma/mate-desktop/package.nix
+++ b/pkgs/by-name/ma/mate-desktop/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-desktop";
+    url = "https://github.com/mate-desktop/mate-desktop";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-icon-theme/package.nix b/pkgs/by-name/ma/mate-icon-theme/package.nix
index b5ff3c9cadff..0404f6ed70fc 100644
--- a/pkgs/by-name/ma/mate-icon-theme/package.nix
+++ b/pkgs/by-name/ma/mate-icon-theme/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-icon-theme";
+    url = "https://github.com/mate-desktop/mate-icon-theme";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-menus/package.nix b/pkgs/by-name/ma/mate-menus/package.nix
index 2faa0b376541..e3b38833bc22 100644
--- a/pkgs/by-name/ma/mate-menus/package.nix
+++ b/pkgs/by-name/ma/mate-menus/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-menus";
+    url = "https://github.com/mate-desktop/mate-menus";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-netbook/package.nix b/pkgs/by-name/ma/mate-netbook/package.nix
index af7d45dee75f..80e1d66ae92b 100644
--- a/pkgs/by-name/ma/mate-netbook/package.nix
+++ b/pkgs/by-name/ma/mate-netbook/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-netbook";
+    url = "https://github.com/mate-desktop/mate-netbook";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-notification-daemon/package.nix b/pkgs/by-name/ma/mate-notification-daemon/package.nix
index e2fa4aef56d0..98916ebdf057 100644
--- a/pkgs/by-name/ma/mate-notification-daemon/package.nix
+++ b/pkgs/by-name/ma/mate-notification-daemon/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-notification-daemon";
+    url = "https://github.com/mate-desktop/mate-notification-daemon";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-polkit/package.nix b/pkgs/by-name/ma/mate-polkit/package.nix
index 363842c17ebc..b30fee656f5b 100644
--- a/pkgs/by-name/ma/mate-polkit/package.nix
+++ b/pkgs/by-name/ma/mate-polkit/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-polkit";
+    url = "https://github.com/mate-desktop/mate-polkit";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-power-manager/package.nix b/pkgs/by-name/ma/mate-power-manager/package.nix
index a46e9e41daee..34175a2c64fa 100644
--- a/pkgs/by-name/ma/mate-power-manager/package.nix
+++ b/pkgs/by-name/ma/mate-power-manager/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-power-manager";
+    url = "https://github.com/mate-desktop/mate-power-manager";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-sensors-applet/package.nix b/pkgs/by-name/ma/mate-sensors-applet/package.nix
index a8496deb4f96..fb8680d845bc 100644
--- a/pkgs/by-name/ma/mate-sensors-applet/package.nix
+++ b/pkgs/by-name/ma/mate-sensors-applet/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-sensors-applet";
+    url = "https://github.com/mate-desktop/mate-sensors-applet";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-settings-daemon/package.nix b/pkgs/by-name/ma/mate-settings-daemon/package.nix
index fb85bdf3875c..84dae7a37b1f 100644
--- a/pkgs/by-name/ma/mate-settings-daemon/package.nix
+++ b/pkgs/by-name/ma/mate-settings-daemon/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-settings-daemon";
+    url = "https://github.com/mate-desktop/mate-settings-daemon";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-user-guide/package.nix b/pkgs/by-name/ma/mate-user-guide/package.nix
index 35d3b97283d0..106eea1b681a 100644
--- a/pkgs/by-name/ma/mate-user-guide/package.nix
+++ b/pkgs/by-name/ma/mate-user-guide/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-user-guide";
+    url = "https://github.com/mate-desktop/mate-user-guide";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/ma/mate-user-share/package.nix b/pkgs/by-name/ma/mate-user-share/package.nix
index 8a3acda40b02..584eb684408e 100644
--- a/pkgs/by-name/ma/mate-user-share/package.nix
+++ b/pkgs/by-name/ma/mate-user-share/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-user-share";
+    url = "https://github.com/mate-desktop/mate-user-share";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/mo/mozo/package.nix b/pkgs/by-name/mo/mozo/package.nix
index c6c23e26894a..650fef4c3f0f 100644
--- a/pkgs/by-name/mo/mozo/package.nix
+++ b/pkgs/by-name/mo/mozo/package.nix
@@ -44,7 +44,7 @@ python3.pkgs.buildPythonApplication rec {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mozo";
+    url = "https://github.com/mate-desktop/mozo";
     odd-unstable = true;
     rev-prefix = "v";
   };
diff --git a/pkgs/by-name/py/python-caja/package.nix b/pkgs/by-name/py/python-caja/package.nix
index f7a09d2358a0..eade9d775f8f 100644
--- a/pkgs/by-name/py/python-caja/package.nix
+++ b/pkgs/by-name/py/python-caja/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/python-caja";
+    url = "https://github.com/mate-desktop/python-caja";
     odd-unstable = true;
     rev-prefix = "v";
   };
