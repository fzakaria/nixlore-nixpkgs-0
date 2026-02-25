From: "DSeeLP" <46624152+DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dvc-sv3: fix build Dropped dependencies on boto3 and aiobotocore as they were dropped upstream ([4bb81c1](https://github.com/treeverse/dvc-s3/commit/4bb81c1e6c994c6b1b6715c82bb6403521a27883) and [a4132b8](https://github.com/treeverse/dvc-s3/commit/a4132b82b8dd63729ba1730238e578e37f1824c9)). Also pulled in `funcy` as its a required dependency. This also fixes the build of `dvc-with-remotes` as dvc-s3 is a dependency.
Date: Wed, 25 Feb 2026 10:23:10 +0000
Message-ID: <493981.patch.e7607ff13198@nixpkgs.nixlore.dev>
In-Reply-To: <493981@nixpkgs.nixlore.dev>
References: <493981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493981/commits/e7607ff131986c5bc7e5f059cbcc6299cec08cdf
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc-s3/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-s3/default.nix b/pkgs/development/python-modules/dvc-s3/default.nix
index af81d9568130..5d22e11e2cdf 100644
--- a/pkgs/development/python-modules/dvc-s3/default.nix
+++ b/pkgs/development/python-modules/dvc-s3/default.nix
@@ -1,13 +1,12 @@
 {
   lib,
-  aiobotocore,
-  boto3,
   buildPythonPackage,
   dvc-objects,
   fetchPypi,
   flatten-dict,
   s3fs,
   setuptools-scm,
+  funcy,
 }:
 
 buildPythonPackage rec {
@@ -24,20 +23,13 @@ buildPythonPackage rec {
   # Prevent circular dependency
   pythonRemoveDeps = [ "dvc" ];
 
-  # dvc-s3 uses boto3 directly, we add in propagatedBuildInputs
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "aiobotocore[boto3]" "aiobotocore"
-  '';
-
   build-system = [ setuptools-scm ];
 
   dependencies = [
-    aiobotocore
-    boto3
     dvc-objects
     flatten-dict
     s3fs
+    funcy
   ];
 
   # Network access is needed for tests
