From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.simple-dftd3: adapt python build to meson
Date: Wed, 06 May 2026 14:50:49 +0000
Message-ID: <517332.patch.d1bce9b3a918@nixpkgs.nixlore.dev>
In-Reply-To: <517332@nixpkgs.nixlore.dev>
References: <517332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517332/commits/d1bce9b3a9184d35582c56de924b17d364e780ac
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/simple-dftd3/python.nix | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix b/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix
index eb8b5a43d68c..9048ff6281ae 100644
--- a/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix
+++ b/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix
@@ -9,10 +9,13 @@
   pyscf,
   ase,
   pytestCheckHook,
+  meson-python,
+  meson,
+  setuptools,
+  pkg-config,
 }:
 
 buildPythonPackage {
-  format = "setuptools";
   inherit (simple-dftd3)
     pname
     version
@@ -20,12 +23,21 @@ buildPythonPackage {
     meta
     ;
 
-  # pytest is also required for installation, not only testing
-  nativeBuildInputs = [ pytestCheckHook ];
+  pyproject = true;
+
+  build-system = [
+    meson-python
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+  ];
 
   buildInputs = [ simple-dftd3 ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cffi
     numpy
     toml
@@ -35,6 +47,7 @@ buildPythonPackage {
     ase
     qcengine
     pyscf
+    pytestCheckHook
   ];
 
   preConfigure = ''
