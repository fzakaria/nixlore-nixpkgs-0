From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.mxnet: refactor
Date: Wed, 13 Aug 2025 18:14:35 +0000
Message-ID: <433447.patch.e14190dcd56b@nixpkgs.nixlore.dev>
In-Reply-To: <433447@nixpkgs.nixlore.dev>
References: <433447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433447/commits/e14190dcd56b4a25077e616424860fe9de701ea1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mxnet/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mxnet/default.nix b/pkgs/development/python-modules/mxnet/default.nix
index a56d2ba49245..b42ba43501fe 100644
--- a/pkgs/development/python-modules/mxnet/default.nix
+++ b/pkgs/development/python-modules/mxnet/default.nix
@@ -1,14 +1,13 @@
 {
   lib,
   buildPythonPackage,
-  pkgs,
-  setuptools,
   distutils,
-  requests,
-  numpy,
   graphviz,
+  numpy,
+  pkgs,
   python,
-  isPy3k,
+  requests,
+  setuptools,
 }:
 
 buildPythonPackage {
@@ -21,9 +20,9 @@ buildPythonPackage {
 
   dependencies = [
     distutils
-    requests
-    numpy
     graphviz
+    numpy
+    requests
   ];
 
   pythonRelaxDeps = [
@@ -33,8 +32,6 @@ buildPythonPackage {
 
   LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.mxnet ];
 
-  doCheck = !isPy3k;
-
   postPatch = ''
     # Required to support numpy >=1.24 where np.bool is removed in favor of just bool
     substituteInPlace python/mxnet/numpy/utils.py \
