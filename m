From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aerosandbox: fix fetch and expose NeuralFoil companion
Date: Sat, 31 Oct 2026 15:49:34 +0000
Message-ID: <581453.patch.eecd1a8baf1b@nixpkgs.nixlore.dev>
In-Reply-To: <581453@nixpkgs.nixlore.dev>
References: <581453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581453/commits/eecd1a8baf1bc808174149cdda33b3f3aacc584a
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 .../python-modules/aerosandbox/default.nix          | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aerosandbox/default.nix b/pkgs/development/python-modules/aerosandbox/default.nix
index d62a6d5b246e..d01f6fcbf888 100644
--- a/pkgs/development/python-modules/aerosandbox/default.nix
+++ b/pkgs/development/python-modules/aerosandbox/default.nix
@@ -12,6 +12,8 @@
   sortedcontainers,
   dill,
   casadi,
+  neuralfoil,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -20,13 +22,12 @@ buildPythonPackage (finalAttrs: {
   format = "wheel";
 
   src = fetchPypi {
-    pname = "AeroSandbox";
-    inherit (finalAttrs) version;
+    inherit (finalAttrs) pname version;
     format = "wheel";
 
     python = "py3";
     dist = "py3";
-    hash = "sha256-usUf1Fdz0h0rdoSLj8Nm984KLZ88Eo+RoTBA7ppJkyM=";
+    hash = "sha256-QvS1tKZ/go+LiTAzuqkJOEw9e8O+cA1bPFWrahjB810=";
   };
 
   build-system = [ setuptools ];
@@ -42,10 +43,14 @@ buildPythonPackage (finalAttrs: {
     casadi
   ];
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   pythonImportsCheck = [ "aerosandbox" ];
 
+  optional-dependencies.neuralfoil = [ neuralfoil ];
+
   pythonRemoveDeps = [
-    # infinite recursion
+    # NeuralFoil depends on AeroSandbox; select both in the Python environment.
     "neuralfoil"
     # not pypa-installed, so no metadata
     # good candidate for https://github.com/NixOS/nixpkgs/pull/518530
