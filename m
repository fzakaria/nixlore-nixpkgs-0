From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] treewide: replace negated `pythonOlder` with `pythonAtLeast`
Date: Sat, 19 Jul 2025 09:22:36 +0000
Message-ID: <426616.patch.b9fd807a5d4a@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616/commits/b9fd807a5d4a11ffe0eba9bdd29737626781edaa
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gensim/default.nix   | 4 ++--
 pkgs/development/python-modules/meep/default.nix     | 4 ++--
 pkgs/development/python-modules/pytomlpp/default.nix | 4 ++--
 pkgs/development/python-modules/remi/default.nix     | 4 ++--
 pkgs/development/python-modules/skein/default.nix    | 6 +++---
 pkgs/development/python-modules/yowsup/default.nix   | 4 ++--
 6 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
index 05311cf6f846..2530da676d27 100644
--- a/pkgs/development/python-modules/gensim/default.nix
+++ b/pkgs/development/python-modules/gensim/default.nix
@@ -11,7 +11,7 @@
   smart-open,
   pyemd,
   pytestCheckHook,
-  pythonOlder,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   # C code generated with CPython3.12 does not work cython_0.
-  disabled = !(pythonOlder "3.12");
+  disabled = pythonAtLeast "3.12";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
index 93294b6f3e39..ff29ee6561bc 100644
--- a/pkgs/development/python-modules/meep/default.nix
+++ b/pkgs/development/python-modules/meep/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  pythonAtLeast,
   setuptools,
   autoreconfHook,
   pkg-config,
@@ -82,7 +82,7 @@ buildPythonPackage rec {
     autograd
     mpi4py
   ]
-  ++ lib.optionals (!pythonOlder "3.12") [
+  ++ lib.optionals (pythonAtLeast "3.12") [
     setuptools # used in python/visualization.py
     distutils
   ];
diff --git a/pkgs/development/python-modules/pytomlpp/default.nix b/pkgs/development/python-modules/pytomlpp/default.nix
index 12d6e311251c..a46881f7f205 100644
--- a/pkgs/development/python-modules/pytomlpp/default.nix
+++ b/pkgs/development/python-modules/pytomlpp/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  pythonAtLeast,
   pybind11,
   pytestCheckHook,
   python-dateutil,
@@ -38,7 +38,7 @@ buildPythonPackage rec {
   ];
 
   # pelican requires > 2.7
-  doCheck = !pythonOlder "3.6";
+  doCheck = pythonAtLeast "3.6";
 
   disabledTests = [
     # incompatible with pytest7
diff --git a/pkgs/development/python-modules/remi/default.nix b/pkgs/development/python-modules/remi/default.nix
index 1e55434b8f9d..ed876e3e5500 100644
--- a/pkgs/development/python-modules/remi/default.nix
+++ b/pkgs/development/python-modules/remi/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  pythonAtLeast,
   setuptools,
   pytestCheckHook,
   matplotlib,
@@ -48,7 +48,7 @@ buildPythonPackage rec {
   dependencies = [
     setuptools # pkg_resources is referenced at runtime
   ]
-  ++ lib.optionals (!pythonOlder "3.13") [
+  ++ lib.optionals (pythonAtLeast "3.13") [
     legacy-cgi
   ];
 
diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
index fc705bfef2a6..4ce109a0c503 100644
--- a/pkgs/development/python-modules/skein/default.nix
+++ b/pkgs/development/python-modules/skein/default.nix
@@ -3,7 +3,7 @@
   callPackage,
   fetchPypi,
   isPy27,
-  pythonOlder,
+  pythonAtLeast,
   lib,
   cryptography,
   grpcio,
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     grpcio
     pyyaml
   ]
-  ++ lib.optionals (!pythonOlder "3.12") [ setuptools ];
+  ++ lib.optionals (pythonAtLeast "3.12") [ setuptools ];
   buildInputs = [ grpcio-tools ];
 
   preBuild = ''
@@ -49,7 +49,7 @@ buildPythonPackage rec {
     # Remove vendorized versioneer
     rm versioneer.py
   ''
-  + lib.optionalString (!pythonOlder "3.12") ''
+  + lib.optionalString (pythonAtLeast "3.12") ''
     substituteInPlace skein/utils.py \
       --replace-fail "distutils" "setuptools._distutils"
   '';
diff --git a/pkgs/development/python-modules/yowsup/default.nix b/pkgs/development/python-modules/yowsup/default.nix
index 39a6579dd7c5..20d8517d549a 100644
--- a/pkgs/development/python-modules/yowsup/default.nix
+++ b/pkgs/development/python-modules/yowsup/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
+  pythonAtLeast,
   isPy3k,
   fetchFromGitHub,
   setuptools,
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     python-axolotl
     six
   ]
-  ++ lib.optionals (!pythonOlder "3.12") [ pyasyncore ];
+  ++ lib.optionals (pythonAtLeast "3.12") [ pyasyncore ];
 
   meta = {
     homepage = "https://github.com/tgalal/yowsup";
