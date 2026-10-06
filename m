From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intensity-normalization: 3.0.1 -> 4.0.0
Date: Tue, 06 Oct 2026 14:29:45 +0000
Message-ID: <570905.patch.27fae375522f@nixpkgs.nixlore.dev>
In-Reply-To: <570905@nixpkgs.nixlore.dev>
References: <570905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570905/commits/27fae375522f7b2e9dbb21144572c6d0192dbf7c
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../intensity-normalization/default.nix         | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/intensity-normalization/default.nix b/pkgs/development/python-modules/intensity-normalization/default.nix
index 7dd8cec9bf90..195a22a7c2bf 100644
--- a/pkgs/development/python-modules/intensity-normalization/default.nix
+++ b/pkgs/development/python-modules/intensity-normalization/default.nix
@@ -2,24 +2,27 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pytestCheckHook,
-  pytest-cov-stub,
   hatchling,
   nibabel,
   numpy,
   scikit-fuzzy,
   scipy,
+  typer,
+  # nativeCheckInputs
+  pytestCheckHook,
+  pytest-cov-stub,
+  hypothesis,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "intensity-normalization";
-  version = "3.0.1";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "intensity_normalization";
     inherit (finalAttrs) version;
-    hash = "sha256-d5f+Ug/ta9RQjk3JwHmVJQr8g93glzf7IcmLxLeA1tQ=";
+    hash = "sha256-aKOyW5fxNksHTQurrClJGowuq4coDTID2m9KAQI7ZIQ=";
   };
 
   build-system = [ hatchling ];
@@ -29,9 +32,11 @@ buildPythonPackage (finalAttrs: {
     numpy
     scikit-fuzzy
     scipy
+    typer
   ];
 
   nativeCheckInputs = [
+    hypothesis
     pytestCheckHook
     pytest-cov-stub
   ];
@@ -39,10 +44,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [
     "intensity_normalization"
-    "intensity_normalization.adapters"
-    "intensity_normalization.domain"
-    "intensity_normalization.normalizers"
-    "intensity_normalization.services"
   ];
 
   meta = {
