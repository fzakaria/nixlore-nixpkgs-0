From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.brainflow: rm unused dep `nptyping`, unbreak
Date: Sat, 29 Aug 2026 16:45:47 +0000
Message-ID: <557746.patch.b6fec8150766@nixpkgs.nixlore.dev>
In-Reply-To: <557746@nixpkgs.nixlore.dev>
References: <557746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557746/commits/b6fec8150766aa60297c016bf5151ca171e4f00f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unused since 5.13.0: https://github.com/brainflow-dev/brainflow/commit/cf90732c56ae1e0f3735b50cdff3e93030b67513
---
 pkgs/development/python-modules/brainflow/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/brainflow/default.nix b/pkgs/development/python-modules/brainflow/default.nix
index a48605546008..a61b3c499f59 100644
--- a/pkgs/development/python-modules/brainflow/default.nix
+++ b/pkgs/development/python-modules/brainflow/default.nix
@@ -1,13 +1,12 @@
 {
   buildPythonPackage,
   brainflow,
-  nptyping,
   numpy,
   python,
   setuptools,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   inherit (brainflow)
     pname
     version
@@ -19,15 +18,13 @@ buildPythonPackage {
   pyproject = true;
   build-system = [ setuptools ];
 
-  dependencies = [
-    numpy
-    nptyping
-  ];
+  dependencies = [ numpy ];
 
   buildInputs = [ brainflow ];
 
   postPatch = ''
     cd python_package
+    substituteInPlace setup.py --replace-fail "version='0.0.1'" "version='${finalAttrs.version}'"
   '';
 
   postInstall = ''
@@ -36,4 +33,4 @@ buildPythonPackage {
   '';
 
   pythonImportsCheck = [ "brainflow" ];
-}
+})
