From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpkedit: fix QQuaternion incomplete type error
Date: Fri, 14 Nov 2025 23:31:20 +0000
Message-ID: <461757.patch.2ad4e718c360@nixpkgs.nixlore.dev>
In-Reply-To: <461757@nixpkgs.nixlore.dev>
References: <461757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461757/commits/2ad4e718c36082d8636347ec825926a0ef5112c1
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing QQuaternion header include to fix compilation error with Qt 6.10.0.
The error occurred because QQuaternion was used as a field type without including
the necessary header.
---
 pkgs/by-name/vp/vpkedit/package.nix                    |  1 +
 .../vp/vpkedit/patches/fix-qquaternion-include.patch   | 10 ++++++++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/vp/vpkedit/patches/fix-qquaternion-include.patch

diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
index 74caa9220c66..aaa666d0144e 100644
--- a/pkgs/by-name/vp/vpkedit/package.nix
+++ b/pkgs/by-name/vp/vpkedit/package.nix
@@ -114,6 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/fix-config-and-i18n-paths.patch
     ./patches/fix-installer-cmake.patch
     ./patches/fix-miniz-cmake-dirs.patch
+    ./patches/fix-qquaternion-include.patch
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/vp/vpkedit/patches/fix-qquaternion-include.patch b/pkgs/by-name/vp/vpkedit/patches/fix-qquaternion-include.patch
new file mode 100644
index 000000000000..f62707e7b24e
--- /dev/null
+++ b/pkgs/by-name/vp/vpkedit/patches/fix-qquaternion-include.patch
@@ -0,0 +1,10 @@
+--- a/src/gui/previews/MDLPreview.h
++++ b/src/gui/previews/MDLPreview.h
+@@ -1,6 +1,7 @@
+ #pragma once
+
+ #include <QOpenGLWidget>
++#include <QQuaternion>
+
+ #include "../FileViewer.h"
+
