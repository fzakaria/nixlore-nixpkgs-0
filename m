From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-dotenv: modernize
Date: Wed, 14 Oct 2026 20:36:33 +0000
Message-ID: <574136.patch.dd9556bd62c6@nixpkgs.nixlore.dev>
In-Reply-To: <574136@nixpkgs.nixlore.dev>
References: <574136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574136/commits/dd9556bd62c61de9ae8993aa1d10cfa582f40ec1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-dotenv/default.nix     | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/python-dotenv/default.nix b/pkgs/development/python-modules/python-dotenv/default.nix
index 5484ec1ed413..4ea4f1a2abdb 100644
--- a/pkgs/development/python-modules/python-dotenv/default.nix
+++ b/pkgs/development/python-modules/python-dotenv/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  addBinToPathHook,
   buildPythonPackage,
   click,
   fetchFromGitHub,
@@ -9,7 +10,7 @@
   sh,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-dotenv";
   version = "1.2.4";
   pyproject = true;
@@ -17,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "theskumar";
     repo = "python-dotenv";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nwGqNdc34SblZXamtzpZKVUJNbgXlGSnPFfYOsxqMWU=";
   };
 
@@ -26,24 +27,21 @@ buildPythonPackage rec {
   optional-dependencies.cli = [ click ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     ipython
     pytestCheckHook
     sh
   ]
-  ++ lib.concatAttrValues optional-dependencies;
-
-  preCheck = ''
-    export PATH="$out/bin:$PATH"
-  '';
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "dotenv" ];
 
   meta = {
-    changelog = "https://github.com/theskumar/python-dotenv/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/theskumar/python-dotenv/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Add .env support to your django/flask apps in development and deployments";
     mainProgram = "dotenv";
     homepage = "https://github.com/theskumar/python-dotenv";
     license = lib.licenses.bsdOriginal;
     maintainers = with lib.maintainers; [ erikarvstedt ];
   };
-}
+})
