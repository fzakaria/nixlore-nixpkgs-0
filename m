From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.woob: modernize
Date: Thu, 20 Aug 2026 04:44:42 +0000
Message-ID: <554591.patch.fcd11eacda19@nixpkgs.nixlore.dev>
In-Reply-To: <554591@nixpkgs.nixlore.dev>
References: <554591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554591/commits/fcd11eacda19e051d743c885bbf119ff280a8917
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../development/python-modules/woob/default.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
index 4a0f8577b589..256c8b272e9d 100644
--- a/pkgs/development/python-modules/woob/default.nix
+++ b/pkgs/development/python-modules/woob/default.nix
@@ -16,14 +16,13 @@
   requests,
   rich,
   setuptools,
-  testers,
   unidecode,
   termcolor,
   responses,
-  woob,
+  versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "woob";
   version = "3.7";
   pyproject = true;
@@ -31,7 +30,7 @@ buildPythonPackage rec {
   src = fetchFromGitLab {
     owner = "woob";
     repo = "woob";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-EZHzw+/BIIvmDXG4fF367wsdUTVTHWYb0d0U56ZXwOs=";
   };
 
@@ -63,6 +62,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     responses
+    versionCheckHook
   ];
 
   disabledTests = [
@@ -73,17 +73,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "woob" ];
 
-  passthru.tests.version = testers.testVersion {
-    package = woob;
-    version = "v${version}";
-  };
-
   meta = {
-    changelog = "https://gitlab.com/woob/woob/-/blob/${src.rev}/ChangeLog";
+    changelog = "https://gitlab.com/woob/woob/-/blob/${finalAttrs.src.rev}/ChangeLog";
     description = "Collection of applications and APIs to interact with websites";
     mainProgram = "woob";
     homepage = "https://woob.tech";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ DamienCassou ];
   };
-}
+})
