From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pyside6: fix nixfmt
Date: Sun, 31 May 2026 10:39:21 +0000
Message-ID: <526288.patch.0f922c3ea6f3@nixpkgs.nixlore.dev>
In-Reply-To: <526288@nixpkgs.nixlore.dev>
References: <526288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526288/commits/0f922c3ea6f36c028f5a2bcea168e8de2e997d8d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separate commit to not clutter the functional diff of the previous commit.
---
 .../python-modules/pyside6/default.nix        | 74 ++++++++++---------
 1 file changed, 38 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
index b47bcadbcef2..51ac47ab924d 100644
--- a/pkgs/development/python-modules/pyside6/default.nix
+++ b/pkgs/development/python-modules/pyside6/default.nix
@@ -14,42 +14,44 @@
   pkgsBuildBuild,
 }:
 let
-  packages = with python.pkgs.qt6; [
-    # required
-    python.pkgs.ninja
-    python.pkgs.packaging
-    python.pkgs.setuptools
-    qtbase
-
-    # optional
-    qt3d
-    qtcharts
-    qtconnectivity
-    qtdatavis3d
-    qtdeclarative
-    qthttpserver
-    qtmultimedia
-    qtnetworkauth
-    qtquick3d
-    qtremoteobjects
-    qtscxml
-    qtsensors
-    qtspeech
-    qtsvg
-    qtwebchannel
-    qtwebsockets
-    qtpositioning
-    qtlocation
-    qtshadertools
-    qtserialport
-    qtserialbus
-    qtgraphs
-    qttools
-  ]
-  # qtwebview is broken in cross
-  ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    qtwebview
-  ];
+  packages =
+    with python.pkgs.qt6;
+    [
+      # required
+      python.pkgs.ninja
+      python.pkgs.packaging
+      python.pkgs.setuptools
+      qtbase
+
+      # optional
+      qt3d
+      qtcharts
+      qtconnectivity
+      qtdatavis3d
+      qtdeclarative
+      qthttpserver
+      qtmultimedia
+      qtnetworkauth
+      qtquick3d
+      qtremoteobjects
+      qtscxml
+      qtsensors
+      qtspeech
+      qtsvg
+      qtwebchannel
+      qtwebsockets
+      qtpositioning
+      qtlocation
+      qtshadertools
+      qtserialport
+      qtserialbus
+      qtgraphs
+      qttools
+    ]
+    # qtwebview is broken in cross
+    ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      qtwebview
+    ];
   qt_linked = symlinkJoin {
     name = "qt_linked";
     paths = packages;
