From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.etils: replace importlib_resources with importlib.resources
Date: Mon, 05 Jan 2026 21:30:59 +0000
Message-ID: <477283.patch.0258f6b69d40@nixpkgs.nixlore.dev>
In-Reply-To: <477283@nixpkgs.nixlore.dev>
References: <477283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477283/commits/0258f6b69d40e88f6da3a0d918295c2e684f8ff3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/etils/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/etils/default.nix b/pkgs/development/python-modules/etils/default.nix
index c29bcfd8814f..ba43cd26c647 100644
--- a/pkgs/development/python-modules/etils/default.nix
+++ b/pkgs/development/python-modules/etils/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   flit-core,
 
   # tests
@@ -20,7 +19,6 @@
   packaging,
   protobuf,
   fsspec,
-  importlib-resources,
   typing-extensions,
   zipp,
   absl-py,
@@ -39,14 +37,20 @@ buildPythonPackage rec {
   version = "1.13.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-pbYMcflbzS1D1On7PcOHkSDB9gRyu1zhn3qGCx1E9gc=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  postPatch = ''
+    # https://github.com/google/etils/pull/722
+    substituteInPlace etils/epath/resource_utils.py \
+      --replace-fail importlib_resources importlib.resources
+    substituteInPlace pyproject.toml \
+      --replace-fail '"importlib_resources",' ""
+  '';
+
+  build-system = [ flit-core ];
 
   optional-dependencies = rec {
     array-types = enp;
@@ -73,7 +77,6 @@ buildPythonPackage rec {
     ++ epy;
     epath = [
       fsspec
-      importlib-resources
       typing-extensions
       zipp
     ]
