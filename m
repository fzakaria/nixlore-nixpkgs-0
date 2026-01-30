From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] volatility3: modernize
Date: Fri, 30 Jan 2026 19:58:54 +0000
Message-ID: <485451.patch.c5973ad22133@nixpkgs.nixlore.dev>
In-Reply-To: <485451@nixpkgs.nixlore.dev>
References: <485451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485451/commits/c5973ad22133e7457d3b9471bae58dc08ef26ba0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volatility3/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/vo/volatility3/package.nix b/pkgs/by-name/vo/volatility3/package.nix
index ecf9af3f95a1..e66fb2cbd48d 100644
--- a/pkgs/by-name/vo/volatility3/package.nix
+++ b/pkgs/by-name/vo/volatility3/package.nix
@@ -4,7 +4,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "volatility3";
   version = "2.27.0";
   pyproject = true;
@@ -12,13 +12,11 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "volatilityfoundation";
     repo = "volatility3";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-TtkLxzZq7tmLDpCl1UpOqdCWM7t+dgiUmQMsIg3vUGs=";
   };
 
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
     capstone
@@ -35,14 +33,12 @@ python3.pkgs.buildPythonApplication rec {
   # Project has no tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "volatility3"
-  ];
+  pythonImportsCheck = [ "volatility3" ];
 
   meta = {
     description = "Volatile memory extraction frameworks";
     homepage = "https://www.volatilityfoundation.org/";
-    changelog = "https://github.com/volatilityfoundation/volatility3/releases/tag/${src.tag}";
+    changelog = "https://github.com/volatilityfoundation/volatility3/releases/tag/${finalAttrs.src.tag}";
     license = {
       # Volatility Software License 1.0
       free = false;
@@ -50,4 +46,4 @@ python3.pkgs.buildPythonApplication rec {
     };
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
