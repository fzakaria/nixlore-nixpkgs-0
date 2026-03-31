From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.srpenergy: 1.3.7 -> 1.3.8
Date: Tue, 31 Mar 2026 20:56:34 +0000
Message-ID: <505461.patch.777a7448673d@nixpkgs.nixlore.dev>
In-Reply-To: <505461@nixpkgs.nixlore.dev>
References: <505461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505461/commits/777a7448673dd1b9cc01c17198d844957cc27eb9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lamoreauxlab/srpenergy-api-client-python/compare/1.3.7...1.3.8

Changelog: https://github.com/lamoreauxlab/srpenergy-api-client-python/releases/tag/1.3.8
---
 pkgs/development/python-modules/srpenergy/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/srpenergy/default.nix b/pkgs/development/python-modules/srpenergy/default.nix
index 9a5cda9428a5..a28b6f3a3117 100644
--- a/pkgs/development/python-modules/srpenergy/default.nix
+++ b/pkgs/development/python-modules/srpenergy/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "srpenergy";
-  version = "1.3.7";
+  version = "1.3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lamoreauxlab";
     repo = "srpenergy-api-client-python";
     tag = version;
-    hash = "sha256-bdBF5y9hRj4rceUD5qjHOM9TIaHGElJ36YjWCJgCzX8=";
+    hash = "sha256-V0WDY1tWt5O/35wDDE0e89bqspcKMtl9/QK2A7NIZu8=";
   };
 
   postPatch = ''
@@ -34,6 +34,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTestPaths = [
+    # requires an account
+    "quickstart_test.py"
+  ];
+
   pythonImportsCheck = [ "srpenergy.client" ];
 
   meta = {
