From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.cypari2: 2.2.2 -> 2.2.4
Date: Sun, 02 Nov 2025 13:40:41 +0000
Message-ID: <457799.patch.1fc84d7db0a6@nixpkgs.nixlore.dev>
In-Reply-To: <457799@nixpkgs.nixlore.dev>
References: <457799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457799/commits/1fc84d7db0a64bc256c124f32d0184abec597df8
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cypari2/default.nix        | 33 ++++++++++++-------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/cypari2/default.nix b/pkgs/development/python-modules/cypari2/default.nix
index 204a3ff1e0d1..3a2ff0826ac5 100644
--- a/pkgs/development/python-modules/cypari2/default.nix
+++ b/pkgs/development/python-modules/cypari2/default.nix
@@ -4,7 +4,9 @@
   python,
   fetchPypi,
   pari,
+  pkg-config,
   gmp,
+  meson-python,
   cython,
   cysignals,
 
@@ -15,26 +17,35 @@
 buildPythonPackage rec {
   pname = "cypari2";
   # upgrade may break sage, please test the sage build or ping @timokau on upgrade
-  version = "2.2.2";
-  format = "setuptools";
+  version = "2.2.4";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-E6M4c16iIcEGj4/EFVYb93fYxoclcCvHSVRyZP0JFyA=";
+    hash = "sha256-+fDplKmgsGRhkyBBHh2cMDFYhH4FW1gILv2t5ayX9hM=";
   };
 
-  preBuild = ''
-    # generate cythonized extensions (auto_paridecl.pxd is crucial)
-    ${python.pythonOnBuildForHost.interpreter} setup.py build_ext --inplace
+  preConfigure = ''
+    substituteInPlace cypari2/meson.build \
+       --replace-fail "'cypari2.py'" "'cypari2.pc'"
+    # HACK: remove when Sage migrates to a meson build
+    sed  -i '1i # distutils: libraries = gmp pari' cypari2/paridecl.pxd
   '';
 
-  nativeBuildInputs = [ pari ];
+  build-system = [
+    meson-python
+    cython
+    cysignals
+  ];
 
-  buildInputs = [ gmp ];
+  nativeBuildInputs = [
+    pari
+    pkg-config
+  ];
 
-  propagatedBuildInputs = [
-    cysignals
-    cython
+  buildInputs = [
+    gmp
+    pari
   ];
 
   checkPhase = ''
