From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.pyannote-pipeline: 3.1.2 -> 4.0.0
Date: Sun, 02 Nov 2025 15:28:54 +0000
Message-ID: <457825.patch.4bc88436ba85@nixpkgs.nixlore.dev>
In-Reply-To: <457825@nixpkgs.nixlore.dev>
References: <457825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457825/commits/4bc88436ba85d35fd23c7d854a8a11fe1d715197
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyannote/pyannote-pipeline/compare/3.1.2...4.0.0
---
 .../pyannote-pipeline/default.nix             | 48 ++++++++++++-------
 1 file changed, 32 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pyannote-pipeline/default.nix b/pkgs/development/python-modules/pyannote-pipeline/default.nix
index f4fef29d0d6a..ecd4c17af84e 100644
--- a/pkgs/development/python-modules/pyannote-pipeline/default.nix
+++ b/pkgs/development/python-modules/pyannote-pipeline/default.nix
@@ -1,58 +1,74 @@
 {
   lib,
   buildPythonPackage,
-  docopt,
   fetchFromGitHub,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
+  docopt,
   filelock,
   optuna,
   pyannote-core,
   pyannote-database,
   pyyaml,
-  scikit-learn,
-  setuptools,
+  scipy,
   tqdm,
-  versioneer,
+
+  # tests
+  pytestCheckHook,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pyannote-pipeline";
-  version = "3.1.2";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyannote";
     repo = "pyannote-pipeline";
     tag = version;
-    hash = "sha256-MMMwZMxu8viUt2DgCgymbz2vEMM9TT0ySKL2KPzAPLA=";
+    hash = "sha256-H2yIeCKhZFUkZXww+eaRKMzJrbALdARady02fq/pJrU=";
   };
 
   postPatch = ''
-    # Remove vendorized versioeer.py
-    rm versioneer.py
+    substituteInPlace src/pyannote/pipeline/experiment.py \
+      --replace-fail \
+        'version="Tunable pipelines"' \
+        'version="${version}"'
   '';
 
   build-system = [
-    setuptools
-    versioneer
+    hatch-vcs
+    hatchling
   ];
 
   dependencies = [
+    docopt # imported in pyannote/pipeline/experiment.py
+    filelock
+    optuna
     pyannote-core
     pyannote-database
     pyyaml
-    optuna
+    scipy # imported in pyannote/pipeline/optimizer.py
     tqdm
-    docopt
-    filelock
-    scikit-learn
   ];
 
   pythonImportsCheck = [ "pyannote.pipeline" ];
 
-  meta = with lib; {
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
     description = "Tunable pipelines";
     homepage = "https://github.com/pyannote/pyannote-pipeline";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "pyannote-pipeline";
   };
