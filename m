From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python313Packages.python-toolbox: modernize
Date: Wed, 19 Nov 2025 16:56:04 +0000
Message-ID: <463237.patch.6448f2b9090d@nixpkgs.nixlore.dev>
In-Reply-To: <463237@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237/commits/6448f2b9090d0d740ad188a40d655546516da444
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-toolbox/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-toolbox/default.nix b/pkgs/development/python-modules/python-toolbox/default.nix
index 38c066d77bcd..a6f49f9ad8f9 100644
--- a/pkgs/development/python-modules/python-toolbox/default.nix
+++ b/pkgs/development/python-modules/python-toolbox/default.nix
@@ -4,7 +4,6 @@
   docutils,
   fetchFromGitHub,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "1.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "cool-RR";
     repo = "python_toolbox";
@@ -43,7 +40,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Tools for testing PySnooper";
     homepage = "https://github.com/cool-RR/python_toolbox";
-    changelog = "https://github.com/cool-RR/python_toolbox/releases/tag/${version}";
+    changelog = "https://github.com/cool-RR/python_toolbox/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ seqizz ];
   };
