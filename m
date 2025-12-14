From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kirigami.unwrapped: fix build nondeterminism
Date: Sun, 14 Dec 2025 12:01:45 +0000
Message-ID: <470712.patch.0a8327815cf5@nixpkgs.nixlore.dev>
In-Reply-To: <470712@nixpkgs.nixlore.dev>
References: <470712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470712/commits/0a8327815cf5ce230bbba677cde6a3365ae3c946
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-pick
https://invent.kde.org/plasma/libplasma/-/merge_requests/1991 for wider testing

Fixes #450720
---
 pkgs/kde/frameworks/kirigami/default.nix      |  4 ++
 .../frameworks/kirigami/rb-templates.patch    | 52 +++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/kde/frameworks/kirigami/rb-templates.patch

diff --git a/pkgs/kde/frameworks/kirigami/default.nix b/pkgs/kde/frameworks/kirigami/default.nix
index 83edf8c52654..8344d03c1dbb 100644
--- a/pkgs/kde/frameworks/kirigami/default.nix
+++ b/pkgs/kde/frameworks/kirigami/default.nix
@@ -17,6 +17,10 @@ let
   unwrapped = mkKdeDerivation {
     pname = "kirigami";
 
+    patches = [
+      ./rb-templates.patch
+    ];
+
     extraNativeBuildInputs = [
       qtsvg
       qttools
diff --git a/pkgs/kde/frameworks/kirigami/rb-templates.patch b/pkgs/kde/frameworks/kirigami/rb-templates.patch
new file mode 100644
index 000000000000..7e8cc53fe235
--- /dev/null
+++ b/pkgs/kde/frameworks/kirigami/rb-templates.patch
@@ -0,0 +1,52 @@
+commit a1801928b5eea0bf224c81a638f658bf3a9d9a6c
+Author: Arnout Engelen <arnout@bzzt.net>
+Date:   Wed Nov 26 11:24:02 2025 +0100
+
+    Make qml generation deterministic by adding explicit dependencies
+    
+    Similar to https://qt-project.atlassian.net/browse/QTBUG-137440
+    
+    To fix https://bugs.kde.org/show_bug.cgi?id=513292
+
+diff --git a/src/dialogs/CMakeLists.txt b/src/dialogs/CMakeLists.txt
+index 9bf3cde9..c199c6f5 100644
+--- a/src/dialogs/CMakeLists.txt
++++ b/src/dialogs/CMakeLists.txt
+@@ -5,6 +5,7 @@ ecm_add_qml_module(KirigamiDialogs URI "org.kde.kirigami.dialogs"
+     GENERATE_PLUGIN_SOURCE
+     INSTALLED_PLUGIN_TARGET KF6KirigamiDialogsplugin
+     DEPENDENCIES QtQuick org.kde.kirigami.platform
++    LIBRARIES KirigamiPrimitives
+ )
+ 
+ 
+@@ -26,7 +27,7 @@ set_target_properties(KirigamiDialogs PROPERTIES
+ 
+ target_include_directories(KirigamiDialogs PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/..)
+ 
+-target_link_libraries(KirigamiDialogs PRIVATE Qt6::Quick KirigamiPlatform)
++target_link_libraries(KirigamiDialogs PRIVATE Qt6::Quick KirigamiPlatform KirigamiPrimitives)
+ 
+ ecm_finalize_qml_module(KirigamiDialogs EXPORT KirigamiTargets)
+ 
+diff --git a/src/templates/CMakeLists.txt b/src/templates/CMakeLists.txt
+index b0027ea2..6813a6d0 100644
+--- a/src/templates/CMakeLists.txt
++++ b/src/templates/CMakeLists.txt
+@@ -4,6 +4,8 @@ ecm_add_qml_module(KirigamiTemplates URI "org.kde.kirigami.templates"
+     VERSION 2.0
+     GENERATE_PLUGIN_SOURCE
+     INSTALLED_PLUGIN_TARGET KF6KirigamiTemplates
++    DEPENDENCIES
++    LIBRARIES KirigamiPrimitives KirigamiLayouts
+ )
+ 
+ set_source_files_properties(AppHeaderSizeGroup.qml PROPERTIES
+@@ -37,6 +39,7 @@ set_target_properties(KirigamiTemplates PROPERTIES
+ 
+ target_include_directories(KirigamiTemplates PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/..)
+ 
++target_link_libraries(KirigamiTemplates PRIVATE KirigamiPrimitives KirigamiLayouts)
+ 
+ ecm_finalize_qml_module(KirigamiTemplates EXPORT KirigamiTargets)
+ 
