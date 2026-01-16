From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linssid: 2.7 -> 3.6
Date: Fri, 16 Jan 2026 00:18:13 +0000
Message-ID: <480533.patch.3674b8fece53@nixpkgs.nixlore.dev>
In-Reply-To: <480533@nixpkgs.nixlore.dev>
References: <480533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480533/commits/3674b8fece53395492408cef91b525c33821641c
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linssid/0001-unbundled-qwt.patch          | 43 -------------------
 .../networking/linssid/default.nix            | 23 +++++-----
 2 files changed, 10 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/applications/networking/linssid/0001-unbundled-qwt.patch

diff --git a/pkgs/applications/networking/linssid/0001-unbundled-qwt.patch b/pkgs/applications/networking/linssid/0001-unbundled-qwt.patch
deleted file mode 100644
index 46224ede33d4..000000000000
--- a/pkgs/applications/networking/linssid/0001-unbundled-qwt.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From e57f22a5089f194013534c9a9bbc42ee639297f1 Mon Sep 17 00:00:00 2001
-From: Thomas Tuegel <ttuegel@gmail.com>
-Date: Sat, 19 Sep 2015 11:10:32 -0500
-Subject: [PATCH] unbundled qwt
-
----
- linssid-app/linssid-app.pro | 4 +---
- linssid.pro                 | 4 +---
- 2 files changed, 2 insertions(+), 6 deletions(-)
-
-diff --git a/linssid-app/linssid-app.pro b/linssid-app/linssid-app.pro
-index 26f61e7..7b80b60 100644
---- a/linssid-app/linssid-app.pro
-+++ b/linssid-app/linssid-app.pro
-@@ -19,13 +19,11 @@ QMAKE_CC = gcc
- QMAKE_CXX = g++
- DEFINES += 
- INCLUDEPATH += /usr/include/qt5
--# /usr/local/qwt-6.1.0/include
--INCLUDEPATH += ../qwt-lib/src
- # LIBS += /usr/lib/x86_64-linux-gnu/libboost_regex.a 
- # LIBS += -lboost_regex
- LIBS += -l:libboost_regex.a
- # /usr/local/qwt-6.1.0/lib/libqwt.a
--LIBS += ../qwt-lib/lib/libqwt.a
-+LIBS += -lqwt
- QMAKE_CXXFLAGS += -std=c++11
- #
- TARGET = linssid
-diff --git a/linssid.pro b/linssid.pro
-index 42dc277..26d1a2c 100644
---- a/linssid.pro
-+++ b/linssid.pro
-@@ -1,5 +1,3 @@
- TEMPLATE = subdirs
- CONFIG += ordered
--SUBDIRS = qwt-lib \
--          linssid-app
--linssid-app.depends = qwt-lib
-+SUBDIRS = linssid-app
--- 
-2.5.2
-
diff --git a/pkgs/applications/networking/linssid/default.nix b/pkgs/applications/networking/linssid/default.nix
index b120ed78b549..ca4fa2f85399 100644
--- a/pkgs/applications/networking/linssid/default.nix
+++ b/pkgs/applications/networking/linssid/default.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "linssid";
-  version = "2.7";
+  version = "3.6";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/linssid/LinSSID_${version}/linssid_${version}.orig.tar.gz";
-    sha256 = "13d35rlcjncd8lx3khkgn9x8is2xjd5fp6ns5xsn3w6l4xj9b4gl";
+    sha256 = "sha256-VzAe6T9wjyUSMWZov05xhQLzfyGl6Tto/GBKkDLj5Jw=";
   };
 
   nativeBuildInputs = [
@@ -34,27 +34,24 @@ stdenv.mkDerivation rec {
     qwt6_1
   ];
 
-  patches = [ ./0001-unbundled-qwt.patch ];
-
   postPatch = ''
-    sed -e "s|/usr/include/qt5.*$|& ${qwt6_1}/include|" -i linssid-app/linssid-app.pro
+    sed -e "s|/usr/include/qt5.*$|${qwt6_1}/include|" \
+        -e "s|/usr/include/qwt.*$||" \
+        -e "s|/usr/lib/libqwt.*$|-lqwt|" \
+        -i linssid-app/linssid-app.pro
     sed -e "s|/usr/include/|/nonexistent/|g" -i linssid-app/*.pro
-    sed -e 's|^LIBS .*= .*libboost_regex.a|LIBS += -lboost_regex|' \
-        -e "s|/usr|$out|g" \
-        -i linssid-app/linssid-app.pro linssid-app/linssid.desktop
+    sed -e "s|/usr|$out|g" \
+        -i linssid-app/{linssid-app.pro,linssid.desktop,com.warsev.pkexec.linssid.policy,linssid-pkexec}
     sed -e "s|\.\./\.\./\.\./\.\./usr|$out|g" -i linssid-app/*.ui
-
-    # Remove bundled qwt
-    rm -fr qwt-lib
   '';
 
   qtWrapperArgs = [
-    ''--prefix PATH : ${
+    "--prefix PATH : ${
       lib.makeBinPath [
         wirelesstools
         iw
       ]
-    }''
+    }"
   ];
 
   meta = {
