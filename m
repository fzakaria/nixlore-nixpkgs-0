From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.pystray: support darwin
Date: Wed, 03 Sep 2025 04:57:50 +0000
Message-ID: <439766.patch.f6281453b428@nixpkgs.nixlore.dev>
In-Reply-To: <439766@nixpkgs.nixlore.dev>
References: <439766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439766/commits/f6281453b42837a638be719c6ac15a6289424a93
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pystray/default.nix        | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pystray/default.nix b/pkgs/development/python-modules/pystray/default.nix
index 632356001c59..20843a88ef18 100644
--- a/pkgs/development/python-modules/pystray/default.nix
+++ b/pkgs/development/python-modules/pystray/default.nix
@@ -3,15 +3,17 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
+  gobject-introspection,
+  setuptools,
   pillow,
-  xlib,
   six,
-  xvfb-run,
-  setuptools,
-  gobject-introspection,
   pygobject3,
   gtk3,
+  stdenv,
+  xlib,
   libayatana-appindicator,
+  pyobjc-framework-Quartz,
+  xvfb-run,
   pytest,
 }:
 
@@ -48,22 +50,22 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     pillow
-    xlib
     six
     pygobject3
     gtk3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    xlib
     libayatana-appindicator
-  ];
+  ]
+  ++ lib.optionals stdenv.isDarwin [ pyobjc-framework-Quartz ];
 
-  nativeCheckInputs = [
-    pytest
-    xvfb-run
-  ];
+  nativeCheckInputs = [ pytest ] ++ lib.optionals stdenv.hostPlatform.isLinux [ xvfb-run ];
 
   checkPhase = ''
     runHook preCheck
 
-    xvfb-run -s '-screen 0 800x600x24' pytest tests/menu_descriptor_tests.py
+    ${lib.optionalString stdenv.hostPlatform.isLinux "xvfb-run -s '-screen 0 800x600x24' "}pytest tests/menu_descriptor_tests.py
 
     runHook postCheck
   '';
@@ -75,7 +77,7 @@ buildPythonPackage rec {
       gpl3Plus
       lgpl3Plus
     ];
-    platforms = platforms.linux;
+    platforms = platforms.all;
     maintainers = with maintainers; [ jojosch ];
   };
 }
