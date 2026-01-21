From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Pacakges.pyvex: use github upstream
Date: Wed, 21 Jan 2026 22:21:18 +0000
Message-ID: <482447.patch.8fe7161b6d25@nixpkgs.nixlore.dev>
In-Reply-To: <482447@nixpkgs.nixlore.dev>
References: <482447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482447/commits/8fe7161b6d2532d56334fde6dbb07c207b07e240
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyvex/default.nix          | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index 49d0397efb68..836b52e1e46b 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -5,13 +5,14 @@
   buildPythonPackage,
   buildPackages,
   cffi,
-  fetchPypi,
+  fetchFromGitHub,
   pycparser,
   pythonOlder,
   setuptools,
   scikit-build-core,
   cmake,
   ninja,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -21,9 +22,12 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.11";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-obM8FsChD5ZR8O8CNgKsqC+x9+1WjFMscUUtLi91oQA=";
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = "pyvex";
+    tag = "v${version}";
+    hash = "sha256-65ZjHXxYGfZPUFG1eloGa51CSyo4XTVMs3O3n8le69Q=";
+    fetchSubmodules = true;
   };
 
   build-system = [
@@ -61,12 +65,12 @@ buildPythonPackage rec {
     export CC=${stdenv.cc.targetPrefix}cc
   '';
 
-  # No tests are available on PyPI, GitHub release has tests
-  # Switch to GitHub release after all angr parts are present
-  doCheck = false;
-
   pythonImportsCheck = [ "pyvex" ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   meta = {
     description = "Python interface to libVEX and VEX IR";
     homepage = "https://github.com/angr/pyvex";
