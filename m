From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.dask-glm: pin setuptools to supply pkg_resources
Date: Sun, 20 Sep 2026 21:01:23 +0000
Message-ID: <565343.patch.f7774d136fba@nixpkgs.nixlore.dev>
In-Reply-To: <565343@nixpkgs.nixlore.dev>
References: <565343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565343/commits/f7774d136fba1b0093806884ebba9a48f7d67875
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask-glm/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dask-glm/default.nix b/pkgs/development/python-modules/dask-glm/default.nix
index 3801ae817917..5023411d498d 100644
--- a/pkgs/development/python-modules/dask-glm/default.nix
+++ b/pkgs/development/python-modules/dask-glm/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
 
   # build-system
+  setuptools_80,
   setuptools-scm,
 
   # dependencies
@@ -17,6 +18,7 @@
   dask,
 
   # tests
+  cupy,
   pytest-xdist,
   pytestCheckHook,
 }:
@@ -39,7 +41,11 @@ buildPythonPackage rec {
       --replace-fail "if arr:" "if (arr is not None) and (arr.size > 0):"
   '';
 
-  build-system = [ setuptools-scm ];
+  # Use pinned setuptools for pkg_resources
+  build-system = [
+    setuptools_80
+    setuptools-scm
+  ];
 
   dependencies = [
     cloudpickle
@@ -52,6 +58,7 @@ buildPythonPackage rec {
   ++ dask.optional-dependencies.array;
 
   nativeCheckInputs = [
+    cupy
     pytest-xdist
     pytestCheckHook
   ];
