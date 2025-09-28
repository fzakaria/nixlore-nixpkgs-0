From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] how stupid
Date: Sun, 28 Sep 2025 16:07:58 +0000
Message-ID: <446934.patch.659a06b120a5@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/659a06b120a5ffca361af4c1187033788ad277cc
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dogtail/default.nix        | 31 ++++++-------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index 471ac14fc976..9004af805de9 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  python,
+  python3,
   pygobject3,
   pyatspi,
   pycairo,
@@ -35,38 +35,27 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    wrapGAppsHook
     gobject-introspection
-    glib
-    gtk3
+    wrapGAppsHook
     setuptools
   ];
 
   buildInputs = [
-    gobject-introspection
-    glib
     gtk3
+    glib
   ];
 
-  propagatedBuildInputs = [
-    gobject-introspection
-    pygobject3
-  ];
-
-  dependencies = [
-    at-spi2-core
+  propagatedBuildInputs = with python3.pkgs; [
     pygobject3
-    pyatspi
-    pycairo
   ];
 
-  # Prevent double wrapping.
-  dontWrapGApps = true;
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
-
-  doCheck = false;
+  strictDeps = false; # broken with gobject-introspection setup hook https://github.com/NixOS/nixpkgs/issues/56943
+  doCheck = false; # why?
+  dontWrapGApps = true; # prevent double wrapping
 
-  strictDeps = false;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}") # prevent double wrapping
+  '';
 
   meta = {
     description = "GUI test tool and automation framework that uses Accessibility technologies to communicate with desktop applications";
