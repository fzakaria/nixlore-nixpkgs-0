From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.dvc-s3: modernize
Date: Sun, 01 Mar 2026 10:05:30 +0000
Message-ID: <495478.patch.0a69265d0fb6@nixpkgs.nixlore.dev>
In-Reply-To: <495478@nixpkgs.nixlore.dev>
References: <495478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495478/commits/0a69265d0fb69a4db466744c4aadb16e84c5790c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix build
---
 .../python-modules/dvc-s3/default.nix         | 31 +++++++++----------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-s3/default.nix b/pkgs/development/python-modules/dvc-s3/default.nix
index af81d9568130..fc47f162a15f 100644
--- a/pkgs/development/python-modules/dvc-s3/default.nix
+++ b/pkgs/development/python-modules/dvc-s3/default.nix
@@ -1,42 +1,40 @@
 {
   lib,
-  aiobotocore,
-  boto3,
+  botocore,
   buildPythonPackage,
   dvc-objects,
   fetchPypi,
   flatten-dict,
+  funcy,
   s3fs,
   setuptools-scm,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dvc-s3";
   version = "3.3.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "dvc_s3";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-8dcYpE3O5Rkb60bkSt9LsiiCy46czdjyZAB4q8VkV9Q=";
   };
 
   # Prevent circular dependency
   pythonRemoveDeps = [ "dvc" ];
 
-  # dvc-s3 uses boto3 directly, we add in propagatedBuildInputs
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "aiobotocore[boto3]" "aiobotocore"
-  '';
-
-  build-system = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
-    aiobotocore
-    boto3
+    botocore
     dvc-objects
     flatten-dict
+    funcy
     s3fs
   ];
 
@@ -50,8 +48,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "S3 plugin for dvc";
-    homepage = "https://pypi.org/project/dvc-s3/${version}";
-    changelog = "https://github.com/iterative/dvc-s3/releases/tag/${version}";
+    homepage = "https://pypi.org/project/dvc-s3";
+    changelog = "https://github.com/iterative/dvc-s3/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
-}
+})
