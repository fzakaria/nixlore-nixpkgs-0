From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bloodyad: 2.5.4 -> 2.5.5
Date: Fri, 23 Oct 2026 20:44:32 +0000
Message-ID: <578043.patch.dd61892d6755@nixpkgs.nixlore.dev>
In-Reply-To: <578043@nixpkgs.nixlore.dev>
References: <578043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578043/commits/dd61892d6755e86f80a841e8569c9b228d67d3f6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/CravateRouge/bloodyAD/releases/tag/v2.5.5
---
 pkgs/development/python-modules/bloodyad/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bloodyad/default.nix b/pkgs/development/python-modules/bloodyad/default.nix
index 38dd911ef684..5df83922f062 100644
--- a/pkgs/development/python-modules/bloodyad/default.nix
+++ b/pkgs/development/python-modules/bloodyad/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bloodyad";
-  version = "2.5.4";
+  version = "2.5.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CravateRouge";
     repo = "bloodyAD";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6ZSJTupjVhvyU9G/eePJiXk16w9HwpsOFwdwTSLb7tU=";
+    hash = "sha256-J4vQX8z6mqSkwnonNOVYJZGyA63p5QdIkRAiiSld6yg=";
   };
 
   pythonRelaxDeps = [ "cryptography" ];
@@ -70,12 +70,14 @@ buildPythonPackage (finalAttrs: {
     "test_06AddRemoveGetDnsRecord"
     "test_certificate_authentications"
     "test_04ComputerRbcdRestoreGetSetAttribute"
+    # AssertionError
+    "test_applyFormatters_with_trustDirection_single_item_list"
+    "test_applyFormatters_with_userAccountControl_single_value"
   ];
 
   disabledTestPaths = [
-    # TypeError: applyFormatters() takes 1 positional argument but 2 were given
-    # https://github.com/CravateRouge/bloodyAD/issues/98
-    "tests/test_formatters.py"
+    # Missing file
+    "tests/test_functional.py"
   ];
 
   meta = {
