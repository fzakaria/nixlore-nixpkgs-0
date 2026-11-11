From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/65] python3Packages.jupyter-threejs-sage: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:37 +0000
Message-ID: <586858.patch.b9b207cf5744@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/b9b207cf5744b5be8b4943e207dc1d3efe2413b1
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jupyter-threejs-sage/default.nix          | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/jupyter-threejs-sage/default.nix

diff --git a/pkgs/development/python-modules/passagemath/jupyter-threejs-sage/default.nix b/pkgs/development/python-modules/passagemath/jupyter-threejs-sage/default.nix
new file mode 100644
index 000000000000..fb05ab544263
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/jupyter-threejs-sage/default.nix
@@ -0,0 +1,36 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  lib,
+}:
+buildPythonPackage rec {
+  pname = "jupyter-threejs-sage";
+  version = "122";
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "passagemath";
+    repo = "jupyter-threejs-sage";
+    rev = "a607f4d3c2ecbba166b584c478019eb01c4628f1";
+    inherit version;
+    hash = "sha256-p/tTsfbCPLsndp1OPG6POQomf2cElzClnr0poKJBx+w=";
+  };
+
+  pythonImportsCheck = [ "jupyter_threejs_sage" ];
+
+  meta = {
+    description = "Custom build of Three.js for SageMath";
+    longDescription = ''
+            This package provides a single minified Javascript file `three.min.js`, which combines
+      standard Three.js with a number of scripts from `examples/jsm/`.
+
+            The file is made available both as package data of a Python package `jupyter_threejs_sage` (for local access by SageMath) and as a Jupyter notebook extension (to be installed in the Jupyter notebook's Python environment).
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.mit;
+  };
+}
