From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.three-merge: enable tests
Date: Fri, 31 Jul 2026 14:20:26 +0000
Message-ID: <547776.patch.124549c98ec3@nixpkgs.nixlore.dev>
In-Reply-To: <547776@nixpkgs.nixlore.dev>
References: <547776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547776/commits/124549c98ec3ce369ef9c847473fabf3cd07d40b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/three-merge/default.nix        | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/three-merge/default.nix b/pkgs/development/python-modules/three-merge/default.nix
index c6279b9d9226..37d3cabdf405 100644
--- a/pkgs/development/python-modules/three-merge/default.nix
+++ b/pkgs/development/python-modules/three-merge/default.nix
@@ -1,9 +1,10 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   diff-match-patch,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -13,16 +14,20 @@ buildPythonPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
-  src = fetchPypi {
-    pname = "three-merge";
-    inherit (finalAttrs) version;
-    hash = "sha256-YPav4URZVWDWOuMmJTUbzvO5RzO1Trl4AKn+sPPZ2XA=";
+  # pypi does not contain test files
+  src = fetchFromGitHub {
+    owner = "spyder-ide";
+    repo = "three-merge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BtWgBOSddLB7mQoc8vhGKxBBkdnvyASyrwRLA7lGgrs=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ diff-match-patch ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "three_merge" ];
 
   meta = {
