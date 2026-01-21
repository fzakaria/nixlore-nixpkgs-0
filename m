From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.breeze: split out lib and bin outputs
Date: Wed, 21 Jan 2026 22:42:20 +0000
Message-ID: <482454.patch.a61888dce8ed@nixpkgs.nixlore.dev>
In-Reply-To: <482454@nixpkgs.nixlore.dev>
References: <482454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482454/commits/a61888dce8edebf7e28fffcd202ca1aba5f8d298
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/kde/plasma/breeze/default.nix         | 12 +++++++++++-
 pkgs/kde/plasma/plasma-desktop/default.nix |  2 +-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/plasma/breeze/default.nix b/pkgs/kde/plasma/breeze/default.nix
index ee32c6ccbc42..96d992fdf9eb 100644
--- a/pkgs/kde/plasma/breeze/default.nix
+++ b/pkgs/kde/plasma/breeze/default.nix
@@ -10,6 +10,8 @@ mkKdeDerivation {
 
   outputs = [
     "out"
+    "lib"
+    "bin"
     "dev"
     "qt5"
   ];
@@ -42,12 +44,20 @@ mkKdeDerivation {
     "-DKF5Kirigami2_DIR=${libsForQt5.kirigami2.dev}/lib/cmake/KF5Kirigami2"
     "-DKF5WidgetsAddons_DIR=${libsForQt5.kwidgetsaddons.dev}/lib/cmake/KF5WidgetsAddons"
     "-DKF5WindowSystem_DIR=${libsForQt5.kwindowsystem.dev}/lib/cmake/KF5WindowSystem"
+
+    # Remove once the defaults are less silly
+    "-DKDE_INSTALL_DATADIR=${placeholder "out"}/share"
+    "-DKDE_INSTALL_ICONDIR=${placeholder "out"}/share/icons"
+    "-DKDE_INSTALL_WALLPAPERDIR=${placeholder "out"}/share/wallpapers"
+    "-DKDE_INSTALL_QTPLUGINDIR=${placeholder "lib"}/${qtbase.qtPluginPrefix}"
+    "-DKDE_INSTALL_PLUGINDIR=${placeholder "lib"}/${qtbase.qtPluginPrefix}"
+    "-DKDE_INSTALL_APPDIR=${placeholder "out"}/share/applications"
   ];
 
   # Move Qt5 plugin to Qt5 plugin path
   postInstall = ''
     mkdir -p $qt5/${libsForQt5.qtbase.qtPluginPrefix}/styles
-    mv $out/${qtbase.qtPluginPrefix}/styles/breeze5.so $qt5/${libsForQt5.qtbase.qtPluginPrefix}/styles
+    mv $lib/${qtbase.qtPluginPrefix}/styles/breeze5.so $qt5/${libsForQt5.qtbase.qtPluginPrefix}/styles
   '';
   meta.mainProgram = "breeze-settings6";
 }
diff --git a/pkgs/kde/plasma/plasma-desktop/default.nix b/pkgs/kde/plasma/plasma-desktop/default.nix
index 4401a99d7a48..8f253e123ed7 100644
--- a/pkgs/kde/plasma/plasma-desktop/default.nix
+++ b/pkgs/kde/plasma/plasma-desktop/default.nix
@@ -40,7 +40,7 @@ mkKdeDerivation {
     ./tzdir.patch
     ./no-discover-shortcut.patch
     (replaceVars ./wallpaper-paths.patch {
-      wallpapers = "${lib.getBin breeze}/share/wallpapers";
+      wallpapers = "${breeze}/share/wallpapers";
     })
   ];
 
