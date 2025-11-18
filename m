From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python3Packages.pydantic-extra-types: 2.10.5 -> 2.10.6
Date: Tue, 18 Nov 2025 01:10:24 +0000
Message-ID: <462746.patch.edecdd9e3f3e@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/edecdd9e3f3ee4c3048bf55ed5ef796baf5fb370
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pydantic/pydantic-extra-types/blob/v2.10.6/HISTORY.md
---
 .../pydantic-extra-types/default.nix           | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-extra-types/default.nix b/pkgs/development/python-modules/pydantic-extra-types/default.nix
index 7ca5fb4a06aa..fe6cde0e3210 100644
--- a/pkgs/development/python-modules/pydantic-extra-types/default.nix
+++ b/pkgs/development/python-modules/pydantic-extra-types/default.nix
@@ -6,6 +6,7 @@
   hatchling,
   pydantic,
   typing-extensions,
+  cron-converter,
   semver,
   pendulum,
   phonenumbers,
@@ -13,19 +14,20 @@
   pymongo,
   python-ulid,
   pytz,
+  tzdata,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pydantic-extra-types";
-  version = "2.10.5";
+  version = "2.10.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic-extra-types";
     tag = "v${version}";
-    hash = "sha256-05yGIAgN/sW+Nj7F720ZAHeMz/AyvwHMfzp4OdLREe4=";
+    hash = "sha256-g2a7tfldt39RCZxd9ta/JTPYnfZTTsLE6kA2fuo3fFg=";
   };
 
   build-system = [ hatchling ];
@@ -37,6 +39,7 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     all = [
+      cron-converter
       pendulum
       phonenumbers
       pycountry
@@ -44,7 +47,9 @@ buildPythonPackage rec {
       python-ulid
       pytz
       semver
+      tzdata
     ];
+    cron = [ cron-converter ];
     phonenumbers = [ phonenumbers ];
     pycountry = [ pycountry ];
     semver = [ semver ];
@@ -52,6 +57,15 @@ buildPythonPackage rec {
     pendulum = [ pendulum ];
   };
 
+  pytestFlags = [
+    "-Wignore::DeprecationWarning"
+  ];
+
+  disabledTests = [
+    # https://github.com/pydantic/pydantic-extra-types/issues/346
+    "test_json_schema"
+  ];
+
   pythonImportsCheck = [ "pydantic_extra_types" ];
 
   nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.all;
