From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/40] bashate: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:31:35 +0000
Message-ID: <549305.patch.01a15c141080@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/01a15c1410800928c66691060127f1ff01202802
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashate/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/ba/bashate/package.nix b/pkgs/by-name/ba/bashate/package.nix
index d0ee31928130..c77e574787d9 100644
--- a/pkgs/by-name/ba/bashate/package.nix
+++ b/pkgs/by-name/ba/bashate/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchPypi,
   python3Packages,
-  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -25,16 +24,10 @@ python3Packages.buildPythonApplication rec {
   nativeCheckInputs = with python3Packages; [
     fixtures
     mock
-    stestr
+    stestrCheckHook
     testtools
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    stestr run
-    runHook postCheck
-  '';
-
   pythonImportsCheck = [ "bashate" ];
 
   meta = {
