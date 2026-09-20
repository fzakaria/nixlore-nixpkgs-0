From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zeekscript: modernize
Date: Sun, 20 Sep 2026 14:40:50 +0000
Message-ID: <565254.patch.3fafb075cee2@nixpkgs.nixlore.dev>
In-Reply-To: <565254@nixpkgs.nixlore.dev>
References: <565254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565254/commits/3fafb075cee21b6354c545d300b7ce587af628dd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeekscript/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ze/zeekscript/package.nix b/pkgs/by-name/ze/zeekscript/package.nix
index 32f49114e204..c8f530ddbc3a 100644
--- a/pkgs/by-name/ze/zeekscript/package.nix
+++ b/pkgs/by-name/ze/zeekscript/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "zeekscript";
   version = "1.3.6";
   pyproject = true;
@@ -12,7 +12,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "zeek";
     repo = "zeekscript";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-yky9w1G4e/dfzOGHXqKGxRgD8Uw9X8oJDjT4avJ9wKM=";
   };
 
@@ -27,20 +27,17 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
     pytest-cov-stub
+    pytestCheckHook
+    syrupy
   ];
 
-  checkInputs = with python3.pkgs; [ syrupy ];
-
-  pythonImportsCheck = [
-    "zeekscript"
-  ];
+  pythonImportsCheck = [ "zeekscript" ];
 
   meta = {
     description = "Zeek script formatter and analyzer";
     homepage = "https://github.com/zeek/zeekscript";
-    changelog = "https://github.com/zeek/zeekscript/blob/${src.rev}/CHANGES";
+    changelog = "https://github.com/zeek/zeekscript/blob/${finalAttrs.src.rev}/CHANGES";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       fab
@@ -48,4 +45,4 @@ python3.pkgs.buildPythonApplication rec {
       mdaniels5757
     ];
   };
-}
+})
