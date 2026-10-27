From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.manim: fix
Date: Tue, 27 Oct 2026 12:52:21 +0000
Message-ID: <579645.patch.fa5c292c50f8@nixpkgs.nixlore.dev>
In-Reply-To: <579645@nixpkgs.nixlore.dev>
References: <579645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579645/commits/fa5c292c50f8cde3b49ca49fdfa0d5eb7fae1efe
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/manim/default.nix          | 15 ++++++++-
 .../python-modules/manim/failing_tests.nix    |  2 ++
 .../python-modules/manim/svg-parse-race.patch | 33 +++++++++++++++++++
 3 files changed, 49 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/manim/svg-parse-race.patch

diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
index 8047fd04e5a7..2cc8290f6810 100644
--- a/pkgs/development/python-modules/manim/default.nix
+++ b/pkgs/development/python-modules/manim/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   texliveInfraOnly,
@@ -199,7 +200,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-/CGwhRef6e+BRcodoXd95GwjaPtfC4nM1xvhiz95fNc=";
   };
 
-  patches = [ ./pytest-report-header.patch ];
+  patches = [
+    ./pytest-report-header.patch
+
+    # Parse modified SVGs from memory instead of a fixed temp file next to the source, which races
+    # when tests load the same SVG in parallel
+    ./svg-parse-race.patch
+  ];
 
   postPatch =
     # nixpkgs still ships uv-build < 0.12.1
@@ -285,6 +292,12 @@ buildPythonPackage (finalAttrs: {
   # about 45 of ~1050 tests failing mostly due to demand for display
   disabledTests = import ./failing_tests.nix;
 
+  __impureHostDeps = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Without system fonts, CoreText falls back to LastResort (which draws a box for every glyph,
+    # whitespace included) and text-related tests fail
+    "/System/Library/Fonts"
+  ];
+
   pythonImportsCheck = [ "manim" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/manim/failing_tests.nix b/pkgs/development/python-modules/manim/failing_tests.nix
index 136b928916c2..ee8006c9f4d9 100644
--- a/pkgs/development/python-modules/manim/failing_tests.nix
+++ b/pkgs/development/python-modules/manim/failing_tests.nix
@@ -81,4 +81,6 @@
   # E         ...Full output truncated (9 lines hidden), use '-vv' to show
   "test_manim_cfg_subcommand"
 
+  # Help text changed with click 8.4: `COMMAND` is now rendered as `[COMMAND]`
+  "test_manim_init_subcommand"
 ]
diff --git a/pkgs/development/python-modules/manim/svg-parse-race.patch b/pkgs/development/python-modules/manim/svg-parse-race.patch
new file mode 100644
index 000000000000..53b18ee550b9
--- /dev/null
+++ b/pkgs/development/python-modules/manim/svg-parse-race.patch
@@ -0,0 +1,33 @@
+diff --git a/manim/mobject/svg/svg_mobject.py b/manim/mobject/svg/svg_mobject.py
+index 722efb29..66e99377 100644
+--- a/manim/mobject/svg/svg_mobject.py
++++ b/manim/mobject/svg/svg_mobject.py
+@@ -2,6 +2,7 @@
+ 
+ from __future__ import annotations
+ 
++import io
+ import os
+ from pathlib import Path
+ from typing import Any, Self
+@@ -199,12 +200,14 @@ class SVGMobject(VMobject, metaclass=ConvertToOpenGL):
+         file_path = self.get_file_path()
+         element_tree = ET.parse(file_path)
+         new_tree = self.modify_xml_tree(element_tree)  # type: ignore[arg-type]
+-        # Create a temporary svg file to dump modified svg to be parsed
+-        modified_file_path = file_path.with_name(f"{file_path.stem}_{file_path.suffix}")
+-        new_tree.write(modified_file_path)
+-
+-        svg = se.SVG.parse(modified_file_path)
+-        modified_file_path.unlink()
++        # Dump the modified svg to an in-memory buffer to be parsed.
++        # Writing it next to the original file races when the same svg is
++        # loaded concurrently (e.g. by parallel test workers).
++        buffer = io.BytesIO()
++        new_tree.write(buffer)
++        buffer.seek(0)
++
++        svg = se.SVG.parse(buffer)
+ 
+         mobjects, mobject_dict = self.get_mobjects_from(svg)
+         self.add(*mobjects)
