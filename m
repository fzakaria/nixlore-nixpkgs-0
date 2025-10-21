From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.mercantile: add versionCheckHook
Date: Tue, 21 Oct 2025 07:26:26 +0000
Message-ID: <454113.patch.dfc593b31562@nixpkgs.nixlore.dev>
In-Reply-To: <454113@nixpkgs.nixlore.dev>
References: <454113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454113/commits/dfc593b315628463ad1005c844ad962d95ef9d51
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mercantile/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mercantile/default.nix b/pkgs/development/python-modules/mercantile/default.nix
index 61357b3a7ad6..0c825469ed6e 100644
--- a/pkgs/development/python-modules/mercantile/default.nix
+++ b/pkgs/development/python-modules/mercantile/default.nix
@@ -10,8 +10,9 @@
   click,
 
   # tests
-  pytestCheckHook,
   hypothesis,
+  pytestCheckHook,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -35,9 +36,11 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     hypothesis
+    pytestCheckHook
+    versionCheckHook
   ];
+  versionCheckProgramArg = "--version";
 
   disabledTests = [
     # AssertionError CLI exists with non-zero error code
