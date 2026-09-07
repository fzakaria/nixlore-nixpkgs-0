From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.ufomerge: 1.9.7 -> 1.9.8
Date: Mon, 07 Sep 2026 16:21:08 +0000
Message-ID: <560934.patch.715f2e3e2588@nixpkgs.nixlore.dev>
In-Reply-To: <560934@nixpkgs.nixlore.dev>
References: <560934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560934/commits/715f2e3e258809161cd10de9a34f67e66e7fa2e1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ufomerge/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ufomerge/default.nix b/pkgs/development/python-modules/ufomerge/default.nix
index a77ec5ee7bf0..6833d37c9e6e 100644
--- a/pkgs/development/python-modules/ufomerge/default.nix
+++ b/pkgs/development/python-modules/ufomerge/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonRelaxDepsHook,
   pytestCheckHook,
   setuptools,
   setuptools-scm,
@@ -13,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "ufomerge";
-  version = "1.9.7";
+  version = "1.9.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "ufomerge";
     tag = "v${version}";
-    hash = "sha256-bA0tXopktnkrLTaRmqppqqQgC0nx8MxncO5oTuZeMQc=";
+    hash = "sha256-rIIT4FHdKVob+7AWONWcMCrwVZc4bkzni2csJ9L41fE=";
   };
 
   build-system = [
@@ -38,11 +37,6 @@ buildPythonPackage rec {
     fontfeatures
   ];
 
-  disabledTests = [
-    # Fails with `KeyError: 'B'`
-    "test_28"
-  ];
-
   pythonImportsCheck = [ "ufomerge" ];
 
   meta = {
