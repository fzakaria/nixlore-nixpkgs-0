From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lomiri-qt6.qqc2-suru-style: init at 0.20230630
Date: Wed, 29 Apr 2026 14:09:36 +0000
Message-ID: <514742.patch.40f502d12df0@nixpkgs.nixlore.dev>
In-Reply-To: <514742@nixpkgs.nixlore.dev>
References: <514742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514742/commits/40f502d12df0feee728c51d655c16f0fd25c00c4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  2 +-
 .../lomiri/qml/qqc2-suru-style/default.nix    | 55 +++++++++++++++++--
 2 files changed, 52 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 7fb27d2d29c1..830934908149 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -38,6 +38,7 @@ let
       };
       lomiri-ui-extras = callPackage ./qml/lomiri-ui-extras { };
       lomiri-ui-toolkit = callPackage ./qml/lomiri-ui-toolkit { };
+      qqc2-suru-style = callPackage ./qml/qqc2-suru-style { };
 
       #### Services
       biometryd = callPackage ./services/biometryd { };
@@ -90,7 +91,6 @@ let
       lomiri-notifications = callPackage ./qml/lomiri-notifications { };
       lomiri-push-qml = callPackage ./qml/lomiri-push-qml { };
       lomiri-settings-components = callPackage ./qml/lomiri-settings-components { };
-      qqc2-suru-style = callPackage ./qml/qqc2-suru-style { };
 
       #### Services
       hfd-service = callPackage ./services/hfd-service { };
diff --git a/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix b/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
index 809cceec9006..02a489678f25 100644
--- a/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
+++ b/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
@@ -2,12 +2,24 @@
   stdenv,
   lib,
   fetchFromGitLab,
+  fetchpatch,
   gitUpdater,
+  cmake,
   qmake,
+  qtbase,
   qtdeclarative,
-  qtquickcontrols2,
+
+  # Qt5-only
+  qtgraphicaleffects ? null,
+  qtquickcontrols2 ? null,
+
+  # Qt6-only
+  qt5compat ? null,
 }:
 
+let
+  withQt6 = lib.strings.versionAtLeast qtbase.version "6";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "qqc2-suru-style";
   version = "0.20230630";
@@ -19,16 +31,51 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-kAgHsNWwUWxHg26bTMmlq8m9DR4+ob4pl/oUX7516hM=";
   };
 
+  patches = [
+    # https://gitlab.com/ubports/development/core/qqc2-suru-style/-/merge_requests/69
+    # Remove when version > 0.20230630
+    (fetchpatch {
+      name = "0001-qqc2-suru-style-Qt6-port.patch";
+      url = "https://gitlab.com/ubports/development/core/qqc2-suru-style/-/commit/30b662113900ce2a4e27a0647e439ffdba5fd609.patch";
+      hash = "sha256-RCXEhDUgMqi+oeY313hXOVTr3rGiyF/Mqe/Uf4+YaBU=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace qqc2-suru/suru.pri \
+      --replace-fail '$$[QT_INSTALL_QML]' "$out/${qtbase.qtQmlPrefix}"
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        "\''${CMAKE_INSTALL_LIBDIR}/qt\''${QT_MAJOR_VERSION}/qml" \
+        '${qtbase.qtQmlPrefix}'
+  '';
+
   # QMake can't find Qt modules from buildInputs
-  strictDeps = false;
+  strictDeps = withQt6;
 
-  nativeBuildInputs = [ qmake ];
+  nativeBuildInputs = lib.optionals (!withQt6) [ qmake ] ++ lib.optionals withQt6 [ cmake ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     qtdeclarative
+  ]
+  ++ lib.optionals (!withQt6) [
+    # Qt6: Deprecated, moved to core5compat
+    qtgraphicaleffects
+
+    # Qt6: Folded into qtdeclarative
     qtquickcontrols2
+  ]
+  ++ lib.optionals withQt6 [
+    # Not ported away from qtgraphicaleffects yet
+    qt5compat
+  ];
+
+  cmakeFlags = [
+    (lib.strings.cmakeFeature "QT_VERSION_MAJOR" (lib.versions.major qtbase.version))
   ];
 
+  # QML plugin
   dontWrapQtApps = true;
 
   passthru.updateScript = gitUpdater { };
