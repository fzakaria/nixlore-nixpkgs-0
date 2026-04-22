From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lomiri-qt6.lomiri-ui-toolkit: Fix Qt 6.11 compatibility
Date: Wed, 22 Apr 2026 09:15:22 +0000
Message-ID: <512310.patch.5e238ea68de4@nixpkgs.nixlore.dev>
In-Reply-To: <512310@nixpkgs.nixlore.dev>
References: <512310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512310/commits/5e238ea68de463401f7cc5242796bc52fbf46801
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/qml/lomiri-ui-toolkit/default.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
index 050a538c9dc1..4711cf27b81f 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
@@ -128,6 +128,18 @@ stdenv.mkDerivation (finalAttrs: {
       tests/unit/visual/tst_imageprovider.11.qml \
       --replace-fail '/usr/share' '${suru-icon-theme}/share'
   ''
+  # Adjust to Qt 6.11, TODO report & submit upstream
+  + lib.optionalString withQt6 ''
+    substituteInPlace apicheck/apicheck.cpp \
+      --replace-fail \
+        'attachedPropertiesType(QQmlEnginePrivate::get(currentEngine))' \
+        'attachedPropertiesType(QQmlTypeLoader::get(currentEngine))'
+
+    substituteInPlace src/LomiriToolkit/ucstylehints.cpp \
+      --replace-fail \
+        'QQmlEnginePrivate::getV4Engine(qmlEngine(this))' \
+        'qmlEngine(this)->handle()'
+  ''
   + lib.optionalString (!withQt6) ''
     for subproject in po app-launch-profiler lomiri-ui-toolkit-launcher; do
       substituteInPlace $subproject/$subproject.pro \
