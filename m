From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.markdown: use finalAttrs
Date: Fri, 31 Jul 2026 18:22:01 +0000
Message-ID: <547860.patch.38691da2864a@nixpkgs.nixlore.dev>
In-Reply-To: <547860@nixpkgs.nixlore.dev>
References: <547860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547860/commits/38691da2864a0bffe2c888dd58346c8b4aa68d21
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/markdown/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/markdown/default.nix b/pkgs/development/python-modules/markdown/default.nix
index 62e38f6205bc..91024f7208e9 100644
--- a/pkgs/development/python-modules/markdown/default.nix
+++ b/pkgs/development/python-modules/markdown/default.nix
@@ -7,7 +7,7 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "markdown";
   version = "3.10.3";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Python-Markdown";
     repo = "markdown";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-itRigH1234C6hwtGRon4AiDAKafscmhMn22V5J9WtvI=";
   };
 
@@ -29,11 +29,11 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "markdown" ];
 
   meta = {
-    changelog = "https://github.com/Python-Markdown/markdown/blob/${src.tag}/docs/changelog.md";
+    changelog = "https://github.com/Python-Markdown/markdown/blob/${finalAttrs.src.tag}/docs/changelog.md";
     description = "Python implementation of John Gruber's Markdown";
     mainProgram = "markdown_py";
     homepage = "https://github.com/Python-Markdown/markdown";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
