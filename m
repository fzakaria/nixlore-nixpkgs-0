From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.apischema: enable on Python 3.14 with disabled tests
Date: Wed, 05 Aug 2026 17:38:15 +0000
Message-ID: <549606.patch.763bc674a8fb@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/763bc674a8fb52cadf00369737ab05241dfbfa5a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apischema/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/apischema/default.nix b/pkgs/development/python-modules/apischema/default.nix
index 54cd670036b3..bbb78b22f39d 100644
--- a/pkgs/development/python-modules/apischema/default.nix
+++ b/pkgs/development/python-modules/apischema/default.nix
@@ -6,7 +6,7 @@
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest8_3CheckHook,
-  pythonAtLeast,
+  pythonOlder,
   setuptools,
 }:
 
@@ -15,9 +15,6 @@ buildPythonPackage rec {
   version = "0.18.3";
   pyproject = true;
 
-  # Hasn't been updated in two years
-  disabled = pythonAtLeast "3.14";
-
   src = fetchFromGitHub {
     owner = "wyfo";
     repo = "apischema";
@@ -41,6 +38,9 @@ buildPythonPackage rec {
     graphql = [ graphql-core ];
   };
 
+  # Hasn't been updated in two years
+  doCheck = pythonOlder "3.14";
+
   nativeCheckInputs = [
     pytest-asyncio
     pytest8_3CheckHook
