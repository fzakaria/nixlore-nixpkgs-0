From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.gto: 1.7.2 -> 1.8.0
Date: Thu, 11 Sep 2025 17:24:50 +0000
Message-ID: <442104.patch.88ec7dc6b601@nixpkgs.nixlore.dev>
In-Reply-To: <442104@nixpkgs.nixlore.dev>
References: <442104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442104/commits/88ec7dc6b601de0c8117f61ef732ca4f04b06582
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/iterative/gto/releases/tag/1.8.0
---
 pkgs/development/python-modules/gto/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gto/default.nix b/pkgs/development/python-modules/gto/default.nix
index 411804fe201c..0bb1848d491a 100644
--- a/pkgs/development/python-modules/gto/default.nix
+++ b/pkgs/development/python-modules/gto/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "gto";
-  version = "1.7.2";
+  version = "1.8.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     owner = "iterative";
     repo = "gto";
     tag = version;
-    hash = "sha256-8ht22RqiGWqDoBrZnX5p3KKOLVPRm1a54962qKlTK4Q=";
+    hash = "sha256-XgVV/WPs9QcxjVVsdvloo2+QWNViAJE404Nue7ZcBak=";
   };
 
   build-system = [
@@ -78,6 +78,11 @@ buildPythonPackage rec {
     "remote_repo"
     "remote_git_repo"
     "test_action_doesnt_push_even_if_repo_has_remotes_set"
+    # ValueError: stderr not separately captured
+    "test_register"
+    "test_assign"
+    "test_stderr_gto_exception"
+    "test_stderr_exception"
   ];
 
   pythonImportsCheck = [ "gto" ];
@@ -85,7 +90,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Module for Git Tag Operations";
     homepage = "https://github.com/iterative/gto";
-    changelog = "https://github.com/iterative/gto/releases/tag/${version}";
+    changelog = "https://github.com/iterative/gto/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
     mainProgram = "gto";
