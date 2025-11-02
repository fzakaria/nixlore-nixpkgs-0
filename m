From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.pyannote-metrics: 3.3.0 -> 4.0.0
Date: Sun, 02 Nov 2025 15:28:53 +0000
Message-ID: <457825.patch.e50d775b892a@nixpkgs.nixlore.dev>
In-Reply-To: <457825@nixpkgs.nixlore.dev>
References: <457825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457825/commits/e50d775b892a334401a76ff1f828458a1b7325e6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyannote/pyannote-metrics/compare/3.3.0...4.0.0

Changelog: http://pyannote.github.io/pyannote-metrics/changelog.html
---
 .../pyannote-metrics/default.nix              | 53 +++++++++++--------
 1 file changed, 32 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/pyannote-metrics/default.nix b/pkgs/development/python-modules/pyannote-metrics/default.nix
index ca463bb216cd..717811aa2a10 100644
--- a/pkgs/development/python-modules/pyannote-metrics/default.nix
+++ b/pkgs/development/python-modules/pyannote-metrics/default.nix
@@ -1,66 +1,77 @@
 {
   lib,
   buildPythonPackage,
-  docopt,
   fetchFromGitHub,
-  matplotlib,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
   numpy,
   pandas,
   pyannote-core,
   pyannote-database,
-  pythonOlder,
   scikit-learn,
   scipy,
-  setuptools,
-  sympy,
+  # undeclared cli dependencies
+  docopt,
   tabulate,
-  versioneer,
+
+  # tests
+  pytestCheckHook,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pyannote-metrics";
-  version = "3.3.0";
+  version = "4.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "pyannote";
     repo = "pyannote-metrics";
     tag = version;
-    hash = "sha256-tinNdFiUISnzUDnzM8wT3+0W8Dlc9gbCiNoIMo9xNKY=";
+    hash = "sha256-Ga5oSRkVdeQkDnjFcFebdZnFljjyn/TrtV8Y6UJxT2c=";
   };
 
   postPatch = ''
-    # Remove vendorized versioneer.py
-    rm versioneer.py
+    substituteInPlace src/pyannote/metrics/cli.py \
+      --replace-fail \
+        'version="Evaluation"' \
+        'version="${version}"'
   '';
 
   build-system = [
-    setuptools
-    versioneer
+    hatch-vcs
+    hatchling
   ];
 
   dependencies = [
+    numpy
+    pandas
     pyannote-core
     pyannote-database
-    pandas
-    scipy
     scikit-learn
+    scipy
+    # Imported in pyannote/metrics/cli.py
     docopt
     tabulate
-    matplotlib
-    sympy
-    numpy
   ];
 
   pythonImportsCheck = [ "pyannote.metrics" ];
 
-  meta = with lib; {
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
     description = "Toolkit for reproducible evaluation, diagnostic, and error analysis of speaker diarization systems";
     homepage = "https://github.com/pyannote/pyannote-metrics";
     changelog = "http://pyannote.github.io/pyannote-metrics/changelog.html";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "pyannote-metrics";
   };
