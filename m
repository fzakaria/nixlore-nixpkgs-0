From: "Filippo-Galli" <filippo.galli.cr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.joblib: 1.5.3 -> 1.6.0
Date: Mon, 16 Nov 2026 09:23:28 +0000
Message-ID: <588941.patch.612258a3c9d7@nixpkgs.nixlore.dev>
In-Reply-To: <588941@nixpkgs.nixlore.dev>
References: <588941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588941/commits/612258a3c9d7885b1faa44ca0d7806e9de722d8f
X-GitHub-Login: Filippo-Galli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/joblib/default.nix         | 28 +++++++++++--------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
index b4b9c7bf2217..8a74627a42bc 100644
--- a/pkgs/development/python-modules/joblib/default.nix
+++ b/pkgs/development/python-modules/joblib/default.nix
@@ -1,8 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pythonAtLeast,
+  fetchFromGitHub,
   stdenv,
 
   # sets various thread limit env vars for packages
@@ -16,7 +15,9 @@
   # build-system
   setuptools,
 
-  # propagates (optional, but unspecified)
+  # dependencies
+  cloudpickle,
+
   # https://github.com/joblib/joblib#dependencies
   lz4,
   psutil,
@@ -26,19 +27,22 @@
   threadpoolctl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "joblib";
-  version = "1.5.3";
+  version = "1.6.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-hWGjJp5oARBoY/0NbYS7c3vp52MeM6rtP7nOWVNojaM=";
+  src = fetchFromGitHub {
+    owner = "joblib";
+    repo = "joblib";
+    tag = finalAttrs.version;
+    hash = "sha256-z8zXp6fDz7BMraQiN/6OJUayc5ONNzieutFrjvauYQA=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    cloudpickle
     lz4
     psutil
   ];
@@ -69,10 +73,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/joblib/joblib/releases/tag/${version}";
+    changelog = "https://github.com/joblib/joblib/releases/tag/${finalAttrs.src.tag}";
     description = "Lightweight pipelining: using Python functions as pipeline jobs";
     homepage = "https://joblib.readthedocs.io/";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
