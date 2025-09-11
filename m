From: "Benedikt Peetz" <benedikt.peetz@b-peetz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] manim-slides: 5.5.1 -> 5.5.2
Date: Thu, 11 Sep 2025 17:07:24 +0000
Message-ID: <442100.patch.8aebe0d767d2@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/8aebe0d767d2b42848f551c37b1335f930b31cd5
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes some longstanding issues with the package and makes it
actually work again.

fixes: #440756
---
 .../python-modules/manim-slides/default.nix   | 67 +++++++++++++------
 pkgs/top-level/all-packages.nix               | 10 +--
 2 files changed, 50 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
index 9ff812373508..270e6173b672 100644
--- a/pkgs/development/python-modules/manim-slides/default.nix
+++ b/pkgs/development/python-modules/manim-slides/default.nix
@@ -4,11 +4,12 @@
   fetchFromGitHub,
   pythonOlder,
 
+  # Build system
   hatchling,
   hatch-fancy-pypi-readme,
-  manim,
-  ffmpeg,
 
+  # Dependencies
+  ffmpeg,
   beautifulsoup4,
   click,
   click-default-group,
@@ -24,17 +25,19 @@
   rich,
   rtoml,
   tqdm,
-  pyqt6,
 
   # Optional dependencies
   ipython,
-
-  # As Module or application?
-  withGui ? false,
+  manim,
+  manimgl,
+  setuptools,
+  pyqt6,
+  pyside6,
+  docutils,
 }:
 buildPythonPackage rec {
   pname = "manim-slides";
-  version = "5.5.1";
+  version = "5.5.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -43,7 +46,7 @@ buildPythonPackage rec {
     owner = "jeertmans";
     repo = "manim-slides";
     tag = "v${version}";
-    hash = "sha256-V1uopwyA6y+oTofaezA4pR+ewrh0TRmCwoYhIR/iH7I=";
+    hash = "sha256-eCtV3xo6PxB6Nha4XuQmmlkAscmeN0O9tgUZ5L4ZroU=";
   };
 
   build-system = [
@@ -52,11 +55,14 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
-    "rtoml"
-    "qtpy"
+    "rtoml" # We only package version 0.10, but manim-slides depends on 0.11.
+  ];
+  pythonRemoveDeps = [
+    "av" # It can use ffmpeg, which we already provide.
   ];
 
   dependencies = [
+    ffmpeg
     beautifulsoup4
     click
     click-default-group
@@ -72,19 +78,36 @@ buildPythonPackage rec {
     rich
     rtoml
     tqdm
+  ];
 
-    # avconv is a potential alternative
-    ffmpeg
-    # This could also be manimgl, but that is not (yet) packaged
-    manim
-  ]
-  ++ lib.lists.optional (!withGui) ipython
-  ++
-    lib.lists.optional withGui
-      # dependency of qtpy (could also be pyqt5)
-      pyqt6;
+  optional-dependencies = lib.fix (self: {
+    full = self.magic ++ self.manim ++ self.sphinx-directive;
+    magic = self.manim ++ [
+      ipython
+    ];
+    manim = [
+      manim
+    ];
+    manimgl = [
+      manimgl
+      setuptools
+    ];
+    pyqt6 = [
+      pyqt6
+    ];
+    pyqt6-full = self.full ++ self.pyqt6;
+    pyside6 = [
+      pyside6
+    ];
+    pyside6-full = self.full ++ self.pyside6;
+    sphinx-directive = self.manim ++ [
+      docutils
+    ];
+  });
 
-  pythonImportsCheck = [ "manim_slides" ];
+  pythonImportsCheck = [
+    "manim_slides"
+  ];
 
   meta = {
     changelog = "https://github.com/jeertmans/manim-slides/blob/${src.tag}/CHANGELOG.md";
@@ -92,6 +115,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/jeertmans/manim-slides";
     license = lib.licenses.mit;
     mainProgram = "manim-slides";
-    maintainers = with lib.maintainers; [ bpeetz ];
+    maintainers = [ lib.maintainers.bpeetz ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95c8574b1fbf..0b0531700509 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11734,11 +11734,11 @@ with pkgs;
 
   manim = python3Packages.toPythonApplication python3Packages.manim;
 
-  manim-slides = python3Packages.toPythonApplication (
-    python3Packages.manim-slides.override {
-      withGui = true;
-    }
-  );
+  manim-slides =
+    (python3Packages.toPythonApplication python3Packages.manim-slides).overridePythonAttrs
+      (oldAttrs: {
+        dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.pyqt6-full;
+      });
 
   manuskript = libsForQt5.callPackage ../applications/editors/manuskript { };
 
