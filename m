From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fceux: fix build with minizip 1.3.2
Date: Tue, 31 Mar 2026 00:44:34 +0000
Message-ID: <505145.patch.4792d73744de@nixpkgs.nixlore.dev>
In-Reply-To: <505145@nixpkgs.nixlore.dev>
References: <505145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505145/commits/4792d73744de471bd5b6b0e793c90d3e1fb5da9b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 96efcef001df60020a085d705bc20167e3539e62)
---
 .../0001-fix-build-with-minizip-1.3.2.patch   | 39 +++++++++++++++++++
 pkgs/by-name/fc/fceux/package.nix             |  4 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/fc/fceux/0001-fix-build-with-minizip-1.3.2.patch

diff --git a/pkgs/by-name/fc/fceux/0001-fix-build-with-minizip-1.3.2.patch b/pkgs/by-name/fc/fceux/0001-fix-build-with-minizip-1.3.2.patch
new file mode 100644
index 000000000000..3701c37f0fee
--- /dev/null
+++ b/pkgs/by-name/fc/fceux/0001-fix-build-with-minizip-1.3.2.patch
@@ -0,0 +1,39 @@
+From 8c648b4a68e5ebadb4d0f08728e44078954cebae Mon Sep 17 00:00:00 2001
+From: kuflierl <41301536+kuflierl@users.noreply.github.com>
+Date: Fri, 27 Mar 2026 01:28:17 +0100
+Subject: [PATCH] fix: build with minizip 1.3.2
+
+---
+ src/drivers/Qt/AboutWindow.cpp | 2 +-
+ src/drivers/Qt/fceuWrapper.cpp | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/drivers/Qt/AboutWindow.cpp b/src/drivers/Qt/AboutWindow.cpp
+index 025cf360..5638a3c1 100644
+--- a/src/drivers/Qt/AboutWindow.cpp
++++ b/src/drivers/Qt/AboutWindow.cpp
+@@ -23,7 +23,7 @@
+ #include <stdlib.h>
+ #include <string.h>
+ #include <string>
+-#include <unzip.h>
++#include <minizip/unzip.h>
+ 
+ #ifdef _S9XLUA_H
+ #include <lua.h>
+diff --git a/src/drivers/Qt/fceuWrapper.cpp b/src/drivers/Qt/fceuWrapper.cpp
+index 8d241258..5e48eaf7 100644
+--- a/src/drivers/Qt/fceuWrapper.cpp
++++ b/src/drivers/Qt/fceuWrapper.cpp
+@@ -23,7 +23,7 @@
+ #include <stdlib.h>
+ #include <stdint.h>
+ #include <limits.h>
+-#include <unzip.h>
++#include <minizip/unzip.h>
+ 
+ #include <QFileInfo>
+ #include <QStyleFactory>
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index 8b9d74774649..d57a6aeb0324 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2QDiAk2HO9oQ1gNvc7QFZSCbWkCDYW5OJWT8f4bmXyg=";
   };
 
+  patches = [
+    ./0001-fix-build-with-minizip-1.3.2.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
