From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.joserfc: 1.7.4 -> 1.7.7
Date: Fri, 06 Nov 2026 21:07:19 +0000
Message-ID: <584157.patch.a6f369efd71a@nixpkgs.nixlore.dev>
In-Reply-To: <584157@nixpkgs.nixlore.dev>
References: <584157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584157/commits/a6f369efd71ab10fe3a81e83af7cef5b1d7046df
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/authlib/joserfc/compare/1.7.4...1.7.7

Changelog: https://github.com/authlib/joserfc/blob/1.7.7/docs/changelog.rst
---
 pkgs/development/python-modules/joserfc/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/joserfc/default.nix b/pkgs/development/python-modules/joserfc/default.nix
index c91f5026d6be..658c294b3b1b 100644
--- a/pkgs/development/python-modules/joserfc/default.nix
+++ b/pkgs/development/python-modules/joserfc/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "joserfc";
-  version = "1.7.4";
+  version = "1.7.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "authlib";
     repo = "joserfc";
     tag = finalAttrs.version;
-    hash = "sha256-VE5WWkklZXMBPS+mXcJj+HLgyBYZkxu2AthLo5V78J8=";
+    hash = "sha256-birvQGduuehzxZyZsZ1a6l9Y1yMgHKsJqS4MQNAam8E=";
   };
 
   build-system = [ setuptools ];
@@ -39,14 +39,6 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
-  disabledTests = [
-    # https://github.com/authlib/joserfc/issues/94
-    "test_ECDH_ES_with_EC_key"
-    "test_import_p512_key"
-    "test_ec_incorrect_curve"
-    "test_ES512"
-  ];
-
   pythonImportsCheck = [ "joserfc" ];
 
   meta = {
