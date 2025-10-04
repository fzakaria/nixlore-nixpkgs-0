From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] globus-cli: 3.38.0 -> 3.41.0
Date: Sat, 04 Oct 2025 09:44:10 +0000
Message-ID: <448486.patch.58217847482c@nixpkgs.nixlore.dev>
In-Reply-To: <448486@nixpkgs.nixlore.dev>
References: <448486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448486/commits/58217847482c24c3216647fe44cca52df8186db0
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/globus-cli/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/globus-cli/package.nix b/pkgs/by-name/gl/globus-cli/package.nix
index 7b0e8c765957..b6f307957362 100644
--- a/pkgs/by-name/gl/globus-cli/package.nix
+++ b/pkgs/by-name/gl/globus-cli/package.nix
@@ -8,19 +8,20 @@
 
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
     setuptools
     ruamel-yaml
+    flit-core
   ];
 
   dependencies = with python3Packages; [
@@ -51,6 +52,10 @@ python3Packages.buildPythonApplication rec {
     versionCheckHook
   ];
 
+  pythonRelaxDeps = [
+    "globus-sdk"
+  ];
+
   versionCheckProgramArg = "version";
 
   postInstall = ''
