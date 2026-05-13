From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] win2xcur: 0.2.0 -> 0.2.1
Date: Wed, 13 May 2026 16:08:54 +0000
Message-ID: <519838.patch.6351c0caeaf4@nixpkgs.nixlore.dev>
In-Reply-To: <519838@nixpkgs.nixlore.dev>
References: <519838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519838/commits/6351c0caeaf43ac7685b6b6bb91e5c9a4cc386d8
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/win2xcur/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/win2xcur/package.nix b/pkgs/by-name/wi/win2xcur/package.nix
index 1a547d9d3609..d88cb45457c8 100644
--- a/pkgs/by-name/wi/win2xcur/package.nix
+++ b/pkgs/by-name/wi/win2xcur/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "win2xcur";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "quantum5";
     repo = "win2xcur";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uG9yrH1BvdGyFosGBXLNB7lr0w7r89MWhW4gCVS+s1w=";
+    hash = "sha256-zr3zLbjbQAY7McoF89W2Dqgj49mpHDZZBS9zzhqTAm8=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -24,8 +24,11 @@ python3Packages.buildPythonPackage (finalAttrs: {
   ];
 
   pythonImportsCheck = [
+    "win2xcur.main.inspectcur"
     "win2xcur.main.win2xcur"
+    "win2xcur.main.win2xcurtheme"
     "win2xcur.main.x2wincur"
+    "win2xcur.main.x2wincurtheme"
   ];
 
   meta = {
