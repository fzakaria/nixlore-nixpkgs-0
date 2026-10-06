From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.qiskit-optimization: unbreak, add maintainer, replace rec with finalAttrs
Date: Tue, 06 Oct 2026 23:23:49 +0000
Message-ID: <571099.patch.069d7d21b242@nixpkgs.nixlore.dev>
In-Reply-To: <571099@nixpkgs.nixlore.dev>
References: <571099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571099/commits/069d7d21b242ca6259c946ee6b0e67c54793809f
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qiskit-optimization/default.nix           | 38 ++++++++-----------
 1 file changed, 15 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit-optimization/default.nix b/pkgs/development/python-modules/qiskit-optimization/default.nix
index d51312439c8d..a49b655f0921 100644
--- a/pkgs/development/python-modules/qiskit-optimization/default.nix
+++ b/pkgs/development/python-modules/qiskit-optimization/default.nix
@@ -3,24 +3,24 @@
   buildPythonPackage,
   fetchFromGitHub,
 
-  # build-system
+  # build
   setuptools,
 
-  # Python Inputs
-  decorator,
-  docplex,
-  networkx,
-  numpy,
+  # runtime dependencies
   qiskit,
   scipy,
-  # Check Inputs
+  numpy,
+  docplex,
+  networkx,
+
+  # test dependencies
   pytestCheckHook,
   ddt,
   pylatexenc,
   qiskit-aer,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "qiskit-optimization";
   version = "0.7.0";
   pyproject = true;
@@ -28,23 +28,18 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "qiskit";
     repo = "qiskit-optimization";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-aonL08avVZlpGQ/FCZnrsPMvu1lbhRiadzKf/oPndZk=";
   };
 
-  postPatch = ''
-    substituteInPlace requirements.txt --replace "networkx>=2.2,<2.6" "networkx"
-  '';
-
   nativeBuildInputs = [ setuptools ];
 
-  propagatedBuildInputs = [
-    docplex
-    decorator
-    networkx
-    numpy
+  dependencies = [
     qiskit
     scipy
+    numpy
+    docplex
+    networkx
   ];
 
   nativeCheckInputs = [
@@ -55,16 +50,13 @@ buildPythonPackage rec {
   ];
 
   pythonImportsCheck = [ "qiskit_optimization" ];
-  pytestFlags = [ "--durations=10" ];
 
   meta = {
-    # broken because it depends on qiskit-algorithms which is not yet packaged in nixpkgs
-    broken = true;
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
     downloadPage = "https://github.com/QISKit/qiskit-optimization/releases";
     changelog = "https://qiskit.org/documentation/release_notes.html";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ chemonke ];
   };
-}
+})
