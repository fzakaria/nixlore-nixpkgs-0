From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python3Packages.dvc-ssh: modernize
Date: Sun, 01 Mar 2026 10:05:35 +0000
Message-ID: <495478.patch.c9fe3a2f042d@nixpkgs.nixlore.dev>
In-Reply-To: <495478@nixpkgs.nixlore.dev>
References: <495478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495478/commits/c9fe3a2f042d6d30be1033a1c4acda239ea83a58
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dvc-ssh/default.nix          | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-ssh/default.nix b/pkgs/development/python-modules/dvc-ssh/default.nix
index 7b000a5d0acf..85c58dff073a 100644
--- a/pkgs/development/python-modules/dvc-ssh/default.nix
+++ b/pkgs/development/python-modules/dvc-ssh/default.nix
@@ -4,18 +4,19 @@
   buildPythonPackage,
   dvc-objects,
   fetchPypi,
+  setuptools,
   setuptools-scm,
   sshfs,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dvc-ssh";
   version = "4.2.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "dvc_ssh";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-T6yTLF8ivZRE2H1Oez/9bAnMjlbZjrPG1LRDAdNTUBc=";
   };
 
@@ -24,7 +25,10 @@ buildPythonPackage rec {
     "dvc"
   ];
 
-  build-system = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     bcrypt
@@ -51,8 +55,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "SSH plugin for dvc";
-    homepage = "https://pypi.org/project/dvc-ssh/${version}";
-    changelog = "https://github.com/iterative/dvc-ssh/releases/tag/${version}";
+    homepage = "https://pypi.org/project/dvc-ssh/";
+    changelog = "https://github.com/iterative/dvc-ssh/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
-}
+})
