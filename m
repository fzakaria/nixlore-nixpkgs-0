From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "kdePackages.libplasma: fix build nondeterminism"
Date: Sun, 14 Dec 2025 17:32:16 +0000
Message-ID: <470795.patch.3e1f5d9b0fbd@nixpkgs.nixlore.dev>
In-Reply-To: <470795@nixpkgs.nixlore.dev>
References: <470795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470795/commits/3e1f5d9b0fbd7ada62385770814143b05dcf5d95
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/libplasma/default.nix         |  5 ---
 .../plasma/libplasma/rb-extracomponents.patch | 37 -------------------
 2 files changed, 42 deletions(-)
 delete mode 100644 pkgs/kde/plasma/libplasma/rb-extracomponents.patch

diff --git a/pkgs/kde/plasma/libplasma/default.nix b/pkgs/kde/plasma/libplasma/default.nix
index 453c9d328f9e..f13240876725 100644
--- a/pkgs/kde/plasma/libplasma/default.nix
+++ b/pkgs/kde/plasma/libplasma/default.nix
@@ -8,11 +8,6 @@
 mkKdeDerivation {
   pname = "libplasma";
 
-  patches = [
-    # https://invent.kde.org/plasma/libplasma/-/merge_requests/1406
-    ./rb-extracomponents.patch
-  ];
-
   extraNativeBuildInputs = [ pkg-config ];
 
   extraBuildInputs = [
diff --git a/pkgs/kde/plasma/libplasma/rb-extracomponents.patch b/pkgs/kde/plasma/libplasma/rb-extracomponents.patch
deleted file mode 100644
index 393a4df780f0..000000000000
--- a/pkgs/kde/plasma/libplasma/rb-extracomponents.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-commit 49d9faf0b11b3957d36c21f90b9f34933f507438
-Author: Arnout Engelen <arnout@bzzt.net>
-Date:   Sun Dec 14 10:43:57 2025 +0100
-
-    reproducible builds: make qml dependencies explicit
-    
-    Similar to https://qt-project.atlassian.net/browse/QTBUG-137440
-    
-    To fix https://bugs.kde.org/show_bug.cgi?id=512868
-    
-    I'll admit I don't quite know what I'm doing here, I'm mostly guessing and mimicking, but it does seem to remove the nondeterminism :)
-
-diff --git a/src/declarativeimports/plasmaextracomponents/CMakeLists.txt b/src/declarativeimports/plasmaextracomponents/CMakeLists.txt
-index 1a7827819..a8e335af7 100644
---- a/src/declarativeimports/plasmaextracomponents/CMakeLists.txt
-+++ b/src/declarativeimports/plasmaextracomponents/CMakeLists.txt
-@@ -1,4 +1,8 @@
--ecm_add_qml_module(plasmaextracomponentsplugin VERSION 2.0 URI "org.kde.plasma.extras" GENERATE_PLUGIN_SOURCE)
-+ecm_add_qml_module(plasmaextracomponentsplugin URI "org.kde.plasma.extras"
-+  VERSION 2.0
-+  GENERATE_PLUGIN_SOURCE
-+  LIBRARIES org_kde_plasmacomponents3
-+)
- 
- target_sources(plasmaextracomponentsplugin PRIVATE
-     qmenu.cpp
-@@ -42,7 +46,9 @@ target_link_libraries(plasmaextracomponentsplugin PRIVATE
-         Qt6::Qml
-         Qt6::Widgets
-         KF6::WidgetsAddons
--        Plasma::Plasma)
-+        Plasma::Plasma
-+        org_kde_plasmacomponents3
-+)
- 
- ecm_finalize_qml_module(plasmaextracomponentsplugin DESTINATION ${KDE_INSTALL_QMLDIR})
- 
