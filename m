From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nemo-qml-plugin-dbus: move to pkgs/by-name
Date: Thu, 03 Sep 2026 07:27:24 +0000
Message-ID: <559414.patch.fa4d88448b09@nixpkgs.nixlore.dev>
In-Reply-To: <559414@nixpkgs.nixlore.dev>
References: <559414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559414/commits/fa4d88448b099de5cd49d4d04f88ec8a7321f208
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/nemo-qml-plugin-dbus/package.nix       | 41 ++++++++++++++++++
 .../nemo-qml-plugin-dbus/default.nix          | 43 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/ne/nemo-qml-plugin-dbus/package.nix
 delete mode 100644 pkgs/development/libraries/nemo-qml-plugin-dbus/default.nix

diff --git a/pkgs/by-name/ne/nemo-qml-plugin-dbus/package.nix b/pkgs/by-name/ne/nemo-qml-plugin-dbus/package.nix
new file mode 100644
index 000000000000..bfc7a9f8b48f
--- /dev/null
+++ b/pkgs/by-name/ne/nemo-qml-plugin-dbus/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  qt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nemo-qml-plugin-dbus";
+  version = "2.1.24";
+
+  src = fetchFromGitLab {
+    domain = "git.sailfishos.org";
+    owner = "mer-core";
+    repo = "nemo-qml-plugin-dbus";
+    rev = version;
+    sha256 = "1ilg929456d3k0xkvxa5r4k7i4kkw9i8kgah5xx1yq0d9wka0l77";
+  };
+
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.wrapQtAppsHook
+  ];
+
+  postPatch = ''
+    substituteInPlace dbus.pro --replace ' tests' ""
+    substituteInPlace src/nemo-dbus/nemo-dbus.pro \
+      --replace /usr $out \
+      --replace '$$[QT_INSTALL_LIBS]' $out'/lib'
+    substituteInPlace src/plugin/plugin.pro \
+      --replace '$$[QT_INSTALL_QML]' $out'/${qt5.qtbase.qtQmlPrefix}'
+  '';
+
+  meta = {
+    description = "Nemo DBus plugin for qml";
+    homepage = "https://git.sailfishos.org/mer-core/nemo-qml-plugin-dbus/";
+    license = lib.licenses.lgpl2Only;
+    maintainers = [ lib.maintainers.Thra11 ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/nemo-qml-plugin-dbus/default.nix b/pkgs/development/libraries/nemo-qml-plugin-dbus/default.nix
deleted file mode 100644
index e499f7705ba8..000000000000
--- a/pkgs/development/libraries/nemo-qml-plugin-dbus/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  qmake,
-  wrapQtAppsHook,
-  qtbase,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nemo-qml-plugin-dbus";
-  version = "2.1.24";
-
-  src = fetchFromGitLab {
-    domain = "git.sailfishos.org";
-    owner = "mer-core";
-    repo = "nemo-qml-plugin-dbus";
-    rev = version;
-    sha256 = "1ilg929456d3k0xkvxa5r4k7i4kkw9i8kgah5xx1yq0d9wka0l77";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  postPatch = ''
-    substituteInPlace dbus.pro --replace ' tests' ""
-    substituteInPlace src/nemo-dbus/nemo-dbus.pro \
-      --replace /usr $out \
-      --replace '$$[QT_INSTALL_LIBS]' $out'/lib'
-    substituteInPlace src/plugin/plugin.pro \
-      --replace '$$[QT_INSTALL_QML]' $out'/${qtbase.qtQmlPrefix}'
-  '';
-
-  meta = {
-    description = "Nemo DBus plugin for qml";
-    homepage = "https://git.sailfishos.org/mer-core/nemo-qml-plugin-dbus/";
-    license = lib.licenses.lgpl2Only;
-    maintainers = [ lib.maintainers.Thra11 ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f654c50e5ced..39740ff6ab2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6214,8 +6214,6 @@ with pkgs;
 
   mygpoclient = with python3.pkgs; toPythonApplication mygpoclient;
 
-  nemo-qml-plugin-dbus = libsForQt5.callPackage ../development/libraries/nemo-qml-plugin-dbus { };
-
   ncurses5 = ncurses.override {
     abiVersion = "5";
   };
