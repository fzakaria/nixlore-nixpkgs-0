From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pylint-django: 2.6.1-unstable-2025-11-09 -> 2.7.0
Date: Sun, 04 Jan 2026 15:33:55 +0000
Message-ID: <476880.patch.f703360eff32@nixpkgs.nixlore.dev>
In-Reply-To: <476880@nixpkgs.nixlore.dev>
References: <476880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476880/commits/f703360eff32f2e44ddc4ff075d8cecca2d1ae9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pylint-dev/pylint-django/releases/tag/v2.7.0
---
 .../python-modules/pylint-django/default.nix  | 21 ++++++-------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pylint-django/default.nix b/pkgs/development/python-modules/pylint-django/default.nix
index be35eeaa96a1..5f5b4df67dc7 100644
--- a/pkgs/development/python-modules/pylint-django/default.nix
+++ b/pkgs/development/python-modules/pylint-django/default.nix
@@ -11,16 +11,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pylint-django";
-  version = "2.6.1-unstable-2025-11-09";
+  version = "2.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "pylint-django";
-    rev = "e40d785abbf26af0738c14247fb4ac0aa7265b24";
-    hash = "sha256-INQSQjubcwQwspaxevXQOF92L2K9WRLMLYsP18Ffhos=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-f0L/wYedLHtyi3/vro4n29oAY+axnQ5sBv545zD/Gvc=";
   };
 
   build-system = [ poetry-core ];
@@ -38,22 +38,13 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # AttributeError: module 'pylint.interfaces' has no attribute 'IAstroidChecker'
-    "test_migrations_plugin"
-    "func_noerror_model_unicode_lambda"
-    "test_linter_should_be_pickleable_with_pylint_django_plugin_installed"
-    "func_noerror_model_fields"
-    "func_noerror_form_fields"
-  ];
-
   pythonImportsCheck = [ "pylint_django" ];
 
   meta = {
     description = "Pylint plugin to analyze Django applications";
     homepage = "https://github.com/PyCQA/pylint-django";
-    changelog = "https://github.com/pylint-dev/pylint-django/releases/tag/v${version}";
+    changelog = "https://github.com/pylint-dev/pylint-django/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ kamadorueda ];
   };
-}
+})
