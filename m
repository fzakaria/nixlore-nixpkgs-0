From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-benedict: 0.36.0 -> 0.37.0
Date: Sat, 16 May 2026 08:16:09 +0000
Message-ID: <520752.patch.a46ae55747fa@nixpkgs.nixlore.dev>
In-Reply-To: <520752@nixpkgs.nixlore.dev>
References: <520752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520752/commits/a46ae55747fa42ceebcc60313f9a7fc8a019ead2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fabiocaccamo/python-benedict/blob/0.37.0/CHANGELOG.md
---
 .../python-modules/python-benedict/default.nix    | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-benedict/default.nix b/pkgs/development/python-modules/python-benedict/default.nix
index 35103677711d..86356f3898cd 100644
--- a/pkgs/development/python-modules/python-benedict/default.nix
+++ b/pkgs/development/python-modules/python-benedict/default.nix
@@ -16,8 +16,9 @@
   python-slugify,
   pyyaml,
   requests,
+  pydantic,
   setuptools,
-  toml,
+  tomli-w,
   useful-types,
   xlrd,
   xmltodict,
@@ -25,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "python-benedict";
-  version = "0.36.0";
+  version = "0.37.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabiocaccamo";
     repo = "python-benedict";
     tag = version;
-    hash = "sha256-FIajPROnyuMhM2YzlqJm5A5eRp6v39VHb8RJZjmXqxQ=";
+    hash = "sha256-iYCc8e7+7OXpHW2gGxR6ckiTi/Wi5ByqcOFx9e2Eme0=";
   };
 
   pythonRelaxDeps = [ "boto3" ];
@@ -54,9 +55,10 @@ buildPythonPackage rec {
       mailchecker
       openpyxl
       phonenumbers
+      pydantic
       python-dateutil
       pyyaml
-      toml
+      tomli-w
       xlrd
       xmltodict
     ];
@@ -68,7 +70,7 @@ buildPythonPackage rec {
       beautifulsoup4
       openpyxl
       pyyaml
-      toml
+      tomli-w
       xlrd
       xmltodict
     ];
@@ -79,7 +81,8 @@ buildPythonPackage rec {
       python-dateutil
     ];
     s3 = [ boto3 ];
-    toml = [ toml ];
+    schema = [ pydantic ];
+    toml = [ tomli-w ];
     xls = [
       openpyxl
       xlrd
