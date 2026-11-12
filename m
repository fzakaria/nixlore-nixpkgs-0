From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: now using newly added qt mirrors
Date: Thu, 12 Nov 2026 12:14:31 +0000
Message-ID: <587163.patch.94a6dcb09382@nixpkgs.nixlore.dev>
In-Reply-To: <587163@nixpkgs.nixlore.dev>
References: <587163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587163/commits/94a6dcb09382094df872ea0ca7536c189a3521d1
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/mirrors.nix       | 36 ++++++++++++++++++-
 .../qt-6/modules/qtwebengine/default.nix      |  2 +-
 .../libraries/qtinstaller/default.nix         |  2 +-
 .../python-modules/pyside2/default.nix        |  2 +-
 4 files changed, 38 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index ba78f36a17c0..282eb60f863c 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -157,9 +157,43 @@
     "https://ftp.postgresql.org/pub/"
   ];
 
-  # Qt
+  # QT Mirrors (https://download.qt.io/static/mirrorlist/)
   qt = [
     "https://download.qt.io/"
+
+    # Europe
+    "https://www.mirrorservice.org/sites/download.qt-project.org/"
+    "https://qt-mirror.dannhauer.de/"
+    "https://ftp.fau.de/qtproject/"
+    "https://mirror.netcologne.de/qtproject/"
+    "https://mirrors.dotsrc.org/qtproject/"
+    "https://www.nic.funet.fi/pub/mirrors/download.qt-project.org/"
+    "https://mirrors.20i.com/pub/qt.io/"
+    "https://mirrors.ukfast.co.uk/sites/qt.io/"
+    "https://ftp.nluug.nl/languages/qt/"
+    "https://ftp.icm.edu.pl/packages/qt/"
+    "https://mirror.accum.se/mirror/qt.io/qtproject/"
+
+    # North America
+    "https://qt.mirror.constant.com/"
+    "https://mirrors.ocf.berkeley.edu/qt/"
+
+    # Asia
+    "https://mirror.bjtu.edu.cn/qt/"
+    "https://mirror.nyist.edu.cn/qt/"
+    "https://mirrors.sjtug.sjtu.edu.cn/qt/"
+    "https://mirrors.sau.edu.cn/qt/"
+    "https://mirrors.ustc.edu.cn/qtproject/"
+    "https://ftp.jaist.ac.jp/pub/qtproject/"
+    "https://ftp.yz.yamagata-u.ac.jp/pub/qtproject/"
+    "https://mirror.maeen.sa/qtproject/"
+    "https://mirror.ossplanet.net/qtproject/"
+
+    # Oceania
+    "https://mirror.aarnet.edu.au/pub/qtproject/"
+
+    # Africa
+    "https://qtproject.mirror.liquidtelecom.com/"
   ];
 
   # Sage mirrors (https://www.sagemath.org/mirrors.html)
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index c7225706272f..06a769e08f77 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -77,7 +77,7 @@ qtModule {
 
   version = "6.140.0";
   src = fetchzip {
-    url = "https://download.qt.io/official_releases/qtwebengine/6.140/6.140.0/src/qtwebengine-everywhere-src-6.140.0.tar.xz";
+    url = "mirror://qt/official_releases/qtwebengine/6.140/6.140.0/src/qtwebengine-everywhere-src-6.140.0.tar.xz";
     hash = "sha256-t8n34Ica4VIfe026Ubk4hvdJvIPMWrm6eKMITd6evJs=";
   };
 
diff --git a/pkgs/development/libraries/qtinstaller/default.nix b/pkgs/development/libraries/qtinstaller/default.nix
index fb4627c864a1..61f9d9686b64 100644
--- a/pkgs/development/libraries/qtinstaller/default.nix
+++ b/pkgs/development/libraries/qtinstaller/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   version = "2.0.3";
   src = fetchurl {
-    url = "http://download.qt.io/official_releases/qt-installer-framework/${version}/qt-installer-framework-opensource-${version}-src.tar.gz";
+    url = "mirror://qt/official_releases/qt-installer-framework/${version}/qt-installer-framework-opensource-${version}-src.tar.gz";
     hash = "sha256-TngIMMav7Q2Jct1QQqJ3OlKowjtnqOklRlxHAZ7kbwA=";
     name = "qt-installer-framework-opensource-src-${version}.tar.gz";
   };
diff --git a/pkgs/development/python-modules/pyside2/default.nix b/pkgs/development/python-modules/pyside2/default.nix
index 560221978cca..ca1fd453f297 100644
--- a/pkgs/development/python-modules/pyside2/default.nix
+++ b/pkgs/development/python-modules/pyside2/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   version = "5.15.17";
 
   src = fetchurl {
-    url = "https://download.qt.io/official_releases/QtForPython/pyside2/PySide2-${version}-src/pyside-setup-opensource-src-${version}.tar.xz";
+    url = "mirror://qt/official_releases/QtForPython/pyside2/PySide2-${version}-src/pyside-setup-opensource-src-${version}.tar.xz";
     hash = "sha256-hKSzKPamAjW4cXrVIriKe2AAWSYMV6IYntAFEJ8kxSc=";
   };
 
