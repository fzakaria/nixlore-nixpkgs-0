From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qview: migrate to qt6 and add HEIF support
Date: Sun, 19 Oct 2025 05:08:38 +0000
Message-ID: <453428.patch.25b5f3a546d1@nixpkgs.nixlore.dev>
In-Reply-To: <453428@nixpkgs.nixlore.dev>
References: <453428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453428/commits/25b5f3a546d18dd3b2246a6abae997c074820b35
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `qview` has supported Qt6 since version 5.0; this commit migrates
  fully to it.

- Qt6 enables the use of `kdePackages.kimageformats`, which provides
  support for 'HEIF' among other image formats.
---
 pkgs/by-name/qv/qview/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/qv/qview/package.nix b/pkgs/by-name/qv/qview/package.nix
index d3c1fcea9d0d..3a91d9093a43 100644
--- a/pkgs/by-name/qv/qview/package.nix
+++ b/pkgs/by-name/qv/qview/package.nix
@@ -2,7 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  libsForQt5,
+  qt6,
+  kdePackages,
   x11Support ? true,
 }:
 
@@ -17,20 +18,24 @@ stdenv.mkDerivation rec {
     hash = "sha256-EcXhwJcgBLdXa/FQ5LuENlzwnLw4Gt2BGlBO1p5U8tI=";
   };
 
-  qmakeFlags = lib.optionals (!x11Support) [ "CONFIG+=NO_X11" ];
-
   nativeBuildInputs = [
-    libsForQt5.qmake
-    libsForQt5.wrapQtAppsHook
+    qt6.qmake
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qttools
-    libsForQt5.qtimageformats
-    libsForQt5.qtsvg
+    qt6.qtbase
+    qt6.qttools
+    qt6.qtimageformats
+    qt6.qtsvg
+    kdePackages.kimageformats
+  ];
+
+  qmakeFlags = [
+    # See https://github.com/NixOS/nixpkgs/issues/214765
+    "QT_TOOL.lrelease.binary=${lib.getDev qt6.qttools}/bin/lrelease"
   ]
-  ++ lib.optionals x11Support [ libsForQt5.qtx11extras ];
+  ++ lib.optionals (!x11Support) [ "CONFIG+=NO_X11" ];
 
   meta = with lib; {
     description = "Practical and minimal image viewer";
