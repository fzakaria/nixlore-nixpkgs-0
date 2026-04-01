From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lomiri-qt6.lomiri-ui-toolkit: Add ktactilefeedback
Date: Wed, 01 Apr 2026 21:00:40 +0000
Message-ID: <505818.patch.8fb2a33e2d75@nixpkgs.nixlore.dev>
In-Reply-To: <505818@nixpkgs.nixlore.dev>
References: <505818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505818/commits/8fb2a33e2d758c0e00e744d3b687cbc5cb7539b3
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no plans to port qtfeedback to Qt6, instead ktactilefeedback is used.
---
 .../lomiri/qml/lomiri-ui-toolkit/default.nix    | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
index 6593044e6e60..59375bf5a143 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
@@ -12,6 +12,8 @@
   gdb,
   glib,
   kdePackages,
+  # Used on Qt6
+  ktactilefeedback ? null,
   libevdev,
   lttng-ust,
   mesa,
@@ -21,6 +23,7 @@
   qmake,
   qtbase,
   qtdeclarative,
+  # Used on Qt5
   qtfeedback ? null,
   qtgraphicaleffects ? null,
   qtpim ? null,
@@ -53,11 +56,18 @@ let
     [
       qtdeclarative
     ]
+    ++ lib.optionals withQt6 [
+      # Qt5Compat.GraphicalEffects
+      qt5compat
+
+      # Tactile feedback on Qt6
+      ktactilefeedback
+    ]
     ++ lib.optionals (!withQt6) [
       # Deprecated in Qt6
       qtgraphicaleffects
 
-      # Will prolly want this in the future, but needs porting to Qt6
+      # Tactile feedback on Qt5
       qtfeedback
     ]
   );
@@ -189,12 +199,15 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withQt6 [
     # Qt5Compat.GraphicalEffects
     qt5compat
+
+    # Tactile feedback on Qt6
+    ktactilefeedback
   ]
   ++ lib.optionals (!withQt6) [
     # Deprecated in Qt6
     qtgraphicaleffects
 
-    # Will prolly want this in the future, but needs porting to Qt6
+    # Tactile feedback on Qt5
     qtfeedback
   ];
 
