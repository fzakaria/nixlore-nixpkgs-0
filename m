From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] qremotecontrol-server: move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:15 +0000
Message-ID: <486114.patch.8cdd19499dcb@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/8cdd19499dcb389923b6a28ba9b25480c76e4d24
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 ...01-fix-qt5-build-include-QDataStream.patch | 26 ++++++++
 .../qr/qremotecontrol-server/package.nix      | 60 ++++++++++++++++++
 ...01-fix-qt5-build-include-QDataStream.patch | 26 --------
 .../misc/qremotecontrol-server/default.nix    | 62 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 86 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/qr/qremotecontrol-server/0001-fix-qt5-build-include-QDataStream.patch
 create mode 100644 pkgs/by-name/qr/qremotecontrol-server/package.nix
 delete mode 100644 pkgs/servers/misc/qremotecontrol-server/0001-fix-qt5-build-include-QDataStream.patch
 delete mode 100644 pkgs/servers/misc/qremotecontrol-server/default.nix

diff --git a/pkgs/by-name/qr/qremotecontrol-server/0001-fix-qt5-build-include-QDataStream.patch b/pkgs/by-name/qr/qremotecontrol-server/0001-fix-qt5-build-include-QDataStream.patch
new file mode 100644
index 000000000000..0d6c9f15f3db
--- /dev/null
+++ b/pkgs/by-name/qr/qremotecontrol-server/0001-fix-qt5-build-include-QDataStream.patch
@@ -0,0 +1,26 @@
+From 922d3dd36ac72b29ea21c4c728a922b43b19400e Mon Sep 17 00:00:00 2001
+From: Francesco Gazzetta <fgaz@fgaz.me>
+Date: Tue, 14 Jun 2022 17:55:43 +0200
+Subject: [PATCH] Another Qt5 fix
+
+---
+ qtsingleapplication/qtlocalpeer.cpp | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/qtsingleapplication/qtlocalpeer.cpp b/qtsingleapplication/qtlocalpeer.cpp
+index 4a84036..e6ccc72 100644
+--- a/qtsingleapplication/qtlocalpeer.cpp
++++ b/qtsingleapplication/qtlocalpeer.cpp
+@@ -41,6 +41,9 @@
+ 
+ #include "qtlocalpeer.h"
+ #include <QCoreApplication>
++#if (QT_VERSION >= QT_VERSION_CHECK(5, 0, 0))
++#include <QDataStream>
++#endif
+ #include <QTime>
+ 
+ #if defined(Q_OS_WIN)
+-- 
+2.36.0
+
diff --git a/pkgs/by-name/qr/qremotecontrol-server/package.nix b/pkgs/by-name/qr/qremotecontrol-server/package.nix
new file mode 100644
index 000000000000..9b8c48641ec7
--- /dev/null
+++ b/pkgs/by-name/qr/qremotecontrol-server/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  qt5,
+  libxtst,
+}:
+
+stdenv.mkDerivation {
+  pname = "qremotecontrol-server";
+  version = "unstable-2014-11-05"; # basically 2.4.2 + qt5
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/qrc/gitcode";
+    rev = "8f1c55eac10ac8af974c3c20157d90ef57f7308a";
+    sha256 = "sha256-AfFScec5/emG/f+yc5Zn37USIEWzGP/sBifE6Kx8d0E=";
+  };
+
+  patches = [
+    ./0001-fix-qt5-build-include-QDataStream.patch
+  ];
+
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+    libxtst
+  ];
+
+  postPatch = ''
+    substituteInPlace QRemoteControl-Server.pro \
+      --replace /usr $out
+  '';
+
+  meta = {
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ fgaz ];
+    homepage = "https://sourceforge.net/projects/qrc/";
+    description = "Remote control your desktop from your mobile";
+    mainProgram = "qremotecontrol-server";
+    longDescription = ''
+      With QRemoteControl installed on your desktop you can easily control
+      your computer via WiFi from your mobile. By using the touch pad of your
+      Phone you can for example open the internet browser and navigate to
+      the pages you want to visit, use the music player or your media center
+      without being next to your PC or laptop. Summarizing QRemoteControl
+      allows you to do almost everything you would be able to do with a
+      mouse and a keyboard, but from a greater distance. To make these
+      replacements possible QRemoteControl offers you a touch pad, a
+      keyboard, multimedia keys and buttons for starting applications. Even
+      powering on the computer via Wake On Lan is supported.
+    '';
+    # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/servers/misc/qremotecontrol-server/0001-fix-qt5-build-include-QDataStream.patch b/pkgs/servers/misc/qremotecontrol-server/0001-fix-qt5-build-include-QDataStream.patch
deleted file mode 100644
index 0d6c9f15f3db..000000000000
--- a/pkgs/servers/misc/qremotecontrol-server/0001-fix-qt5-build-include-QDataStream.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 922d3dd36ac72b29ea21c4c728a922b43b19400e Mon Sep 17 00:00:00 2001
-From: Francesco Gazzetta <fgaz@fgaz.me>
-Date: Tue, 14 Jun 2022 17:55:43 +0200
-Subject: [PATCH] Another Qt5 fix
-
----
- qtsingleapplication/qtlocalpeer.cpp | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/qtsingleapplication/qtlocalpeer.cpp b/qtsingleapplication/qtlocalpeer.cpp
-index 4a84036..e6ccc72 100644
---- a/qtsingleapplication/qtlocalpeer.cpp
-+++ b/qtsingleapplication/qtlocalpeer.cpp
-@@ -41,6 +41,9 @@
- 
- #include "qtlocalpeer.h"
- #include <QCoreApplication>
-+#if (QT_VERSION >= QT_VERSION_CHECK(5, 0, 0))
-+#include <QDataStream>
-+#endif
- #include <QTime>
- 
- #if defined(Q_OS_WIN)
--- 
-2.36.0
-
diff --git a/pkgs/servers/misc/qremotecontrol-server/default.nix b/pkgs/servers/misc/qremotecontrol-server/default.nix
deleted file mode 100644
index 0c4a5a1c60ef..000000000000
--- a/pkgs/servers/misc/qremotecontrol-server/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  qmake,
-  wrapQtAppsHook,
-  qtbase,
-  libxtst,
-}:
-
-stdenv.mkDerivation {
-  pname = "qremotecontrol-server";
-  version = "unstable-2014-11-05"; # basically 2.4.2 + qt5
-
-  src = fetchgit {
-    url = "https://git.code.sf.net/p/qrc/gitcode";
-    rev = "8f1c55eac10ac8af974c3c20157d90ef57f7308a";
-    sha256 = "sha256-AfFScec5/emG/f+yc5Zn37USIEWzGP/sBifE6Kx8d0E=";
-  };
-
-  patches = [
-    ./0001-fix-qt5-build-include-QDataStream.patch
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    libxtst
-  ];
-
-  postPatch = ''
-    substituteInPlace QRemoteControl-Server.pro \
-      --replace /usr $out
-  '';
-
-  meta = {
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ fgaz ];
-    homepage = "https://sourceforge.net/projects/qrc/";
-    description = "Remote control your desktop from your mobile";
-    mainProgram = "qremotecontrol-server";
-    longDescription = ''
-      With QRemoteControl installed on your desktop you can easily control
-      your computer via WiFi from your mobile. By using the touch pad of your
-      Phone you can for example open the internet browser and navigate to
-      the pages you want to visit, use the music player or your media center
-      without being next to your PC or laptop. Summarizing QRemoteControl
-      allows you to do almost everything you would be able to do with a
-      mouse and a keyboard, but from a greater distance. To make these
-      replacements possible QRemoteControl offers you a touch pad, a
-      keyboard, multimedia keys and buttons for starting applications. Even
-      powering on the computer via Wake On Lan is supported.
-    '';
-    # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4dbeb0552491..70ef90e6905b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8635,8 +8635,6 @@ with pkgs;
 
   pypiserver = with python3Packages; toPythonApplication pypiserver;
 
-  qremotecontrol-server = libsForQt5.callPackage ../servers/misc/qremotecontrol-server { };
-
   rethinkdb = callPackage ../servers/nosql/rethinkdb {
     stdenv = clangStdenv;
     libtool = cctools;
