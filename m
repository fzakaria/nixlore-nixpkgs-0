From: "=" <13063485+clamydo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] generate plugin metadata
Date: Mon, 27 Oct 2025 14:34:20 +0000
Message-ID: <456214.patch.6c26d73731b3@nixpkgs.nixlore.dev>
In-Reply-To: <456214@nixpkgs.nixlore.dev>
References: <456214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456214/commits/6c26d73731b38e22aad623eb6bcbf8a7aa6d03f8
X-GitHub-Login: UnderTheCarpet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/opencloud-desktop/fix-qml-plugin.patch | 36 +++++++++++++++++++
 pkgs/by-name/op/opencloud-desktop/package.nix |  6 ++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/op/opencloud-desktop/fix-qml-plugin.patch

diff --git a/pkgs/by-name/op/opencloud-desktop/fix-qml-plugin.patch b/pkgs/by-name/op/opencloud-desktop/fix-qml-plugin.patch
new file mode 100644
index 000000000000..2125291289e7
--- /dev/null
+++ b/pkgs/by-name/op/opencloud-desktop/fix-qml-plugin.patch
@@ -0,0 +1,36 @@
+diff --git i/src/gui/CMakeLists.txt w/src/gui/CMakeLists.txt
+index 5d85fe4..6d75834 100644
+--- i/src/gui/CMakeLists.txt
++++ w/src/gui/CMakeLists.txt
+@@ -107,6 +107,7 @@ ecm_add_qml_module(OpenCloudGui
+         URI eu.OpenCloud.gui
+         VERSION 1.0
+         NAMESPACE OCC
++        GENERATE_PLUGIN_SOURCE
+         QML_FILES
+             qml/OpenCloud.js
+ 
+diff --git i/src/libsync/CMakeLists.txt w/src/libsync/CMakeLists.txt
+index c6f50fa..9bd2a47 100644
+--- i/src/libsync/CMakeLists.txt
++++ w/src/libsync/CMakeLists.txt
+@@ -101,6 +101,7 @@ ecm_add_qml_module(libsync
+         URI eu.OpenCloud.libsync
+         VERSION 1.0
+         NAMESPACE OCC
++        GENERATE_PLUGIN_SOURCE
+ )
+ 
+ ecm_finalize_qml_module(libsync DESTINATION ${KDE_INSTALL_QMLDIR})
+diff --git i/src/resources/CMakeLists.txt w/src/resources/CMakeLists.txt
+index c127cf1..8c63c99 100644
+--- i/src/resources/CMakeLists.txt
++++ w/src/resources/CMakeLists.txt
+@@ -46,6 +46,7 @@ ecm_add_qml_module(OpenCloudResources
+         URI eu.OpenCloud.resources
+         VERSION 1.0
+         NAMESPACE OCC
++        GENERATE_PLUGIN_SOURCE
+ )
+ 
+ ecm_finalize_qml_module(OpenCloudResources DESTINATION ${KDE_INSTALL_QMLDIR})
diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
index 208765ebc128..34755ffc15ad 100644
--- a/pkgs/by-name/op/opencloud-desktop/package.nix
+++ b/pkgs/by-name/op/opencloud-desktop/package.nix
@@ -20,6 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-NM9SspeMXu1q3tfpcFk4OuLapu/clbotJLu2u4nmAlY=";
   };
 
+  patches = [
+    # Fix QML plugin metadata generation for Qt 6.
+    # Fixed upstream for 3.0.0
+    ./fix-qml-plugin.patch
+  ];
+
   buildInputs = [
     kdePackages.extra-cmake-modules
     qt6.qtbase
