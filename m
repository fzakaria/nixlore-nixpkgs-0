From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] sqlitestudio: use qt5 instead of libsForQt5.qt5
Date: Fri, 05 Jun 2026 02:05:50 +0000
Message-ID: <528188.patch.7372919063bf@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/7372919063bfa0982813ff35336367afb33d70ed
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlitestudio/package.nix | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sq/sqlitestudio/package.nix b/pkgs/by-name/sq/sqlitestudio/package.nix
index 89199313b584..4289be03dc5d 100644
--- a/pkgs/by-name/sq/sqlitestudio/package.nix
+++ b/pkgs/by-name/sq/sqlitestudio/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  libsForQt5,
+  qt5,
   readline,
   tcl,
   python3,
@@ -25,24 +25,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     copyDesktopItems
-  ]
-  ++ (with libsForQt5.qt5; [
-    qmake
-    qttools
-    wrapQtAppsHook
-  ]);
+    qt5.qmake
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
 
   buildInputs = [
     readline
     tcl
     python3
-  ]
-  ++ (with libsForQt5.qt5; [
-    qtbase
-    qtsvg
-    qtdeclarative
-    qtscript
-  ]);
+    qt5.qtbase
+    qt5.qtsvg
+    qt5.qtdeclarative
+    qt5.qtscript
+  ];
 
   qmakeFlags = [
     "./SQLiteStudio3"
