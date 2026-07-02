From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.showit: modernize
Date: Thu, 02 Jul 2026 07:19:13 +0000
Message-ID: <537706.patch.48c4af4e5412@nixpkgs.nixlore.dev>
In-Reply-To: <537706@nixpkgs.nixlore.dev>
References: <537706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537706/commits/48c4af4e54127046c7e70306a7240a5a36370b42
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/showit/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/showit/default.nix b/pkgs/development/python-modules/showit/default.nix
index 863a524e4d48..5d22ce607c53 100644
--- a/pkgs/development/python-modules/showit/default.nix
+++ b/pkgs/development/python-modules/showit/default.nix
@@ -5,7 +5,7 @@
   setuptools,
   numpy,
   matplotlib,
-  pytest,
+  pytestCheckHook,
 }:
 
 buildPythonPackage {
@@ -13,11 +13,13 @@ buildPythonPackage {
   version = "1.1.4";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "freeman-lab";
     repo = "showit";
     rev = "ef76425797c71fbe3795b4302c49ab5be6b0bacb"; # no tags in repo
-    sha256 = "0xd8isrlwwxlgji90lly1sq4l2a37rqvhsmyhv7bd3aj1dyjmdr6";
+    hash = "sha256-JrcqfQtSjbbOhr5quHE+QwlKsA6eUpCifLRzTrOOqHU=";
   };
 
   build-system = [ setuptools ];
@@ -27,11 +29,9 @@ buildPythonPackage {
     matplotlib
   ];
 
-  nativeCheckInputs = [ pytest ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  checkPhase = ''
-    pytest test
-  '';
+  pythonImportsCheck = [ "showit" ];
 
   meta = {
     description = "Simple and sensible display of images";
