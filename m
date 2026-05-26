From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.cypari2: 2.2.2 -> 2.2.4
Date: Tue, 26 May 2026 15:11:06 +0000
Message-ID: <524477.patch.89692a46b84f@nixpkgs.nixlore.dev>
In-Reply-To: <524477@nixpkgs.nixlore.dev>
References: <524477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524477/commits/89692a46b84f1f9b76504915ff4657c42630f999
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 166e16038c91b1783c3dc89a915d50febd0a29a6)
---
 .../python-modules/cypari2/default.nix        | 31 ++++++++++++-------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/cypari2/default.nix b/pkgs/development/python-modules/cypari2/default.nix
index bdf788fbed23..b133b9d144ee 100644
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
 
@@ -15,26 +17,33 @@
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
