From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] globus-cli: 3.38.0 -> 3.41.0
Date: Fri, 06 Feb 2026 16:12:52 +0000
Message-ID: <487673.patch.ce140c713f01@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/ce140c713f01c98890d7771b6a3004b5e56d2f86
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/globus/globus-cli/releases/tag/3.41.0
---
 pkgs/by-name/gl/globus-cli/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/globus-cli/package.nix b/pkgs/by-name/gl/globus-cli/package.nix
index 7b0e8c765957..cd101d19950b 100644
--- a/pkgs/by-name/gl/globus-cli/package.nix
+++ b/pkgs/by-name/gl/globus-cli/package.nix
@@ -8,18 +8,18 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "globus-cli";
-  version = "3.38.0";
+  version = "3.41.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "globus";
     repo = "globus-cli";
     tag = version;
-    hash = "sha256-TjJ0GBXRYSMbWfCkGJSBzToHEjoN5ZJAzZe2yiRJhtg=";
+    hash = "sha256-bTS4dXQU49asmPmgUnf4VjAWJ34+1YbXmCJ4KOeOoMI=";
   };
 
   build-system = with python3Packages; [
-    setuptools
+    flit-core
     ruamel-yaml
   ];
 
@@ -32,6 +32,8 @@ python3Packages.buildPythonApplication rec {
     requests
   ];
 
+  pythonRelaxDeps = [ "globus-sdk" ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs = with python3Packages; [
