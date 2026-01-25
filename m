From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.{botocore,boto3}: 1.40.18 -> 1.42.36
Date: Sun, 25 Jan 2026 22:14:37 +0000
Message-ID: <483780.patch.ca30daf1bf9e@nixpkgs.nixlore.dev>
In-Reply-To: <483780@nixpkgs.nixlore.dev>
References: <483780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483780/commits/ca30daf1bf9e0a746a2c8521eb68d28acddcefa1
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/boto/botocore/compare/1.40.18...1.42.36

Changelog: https://github.com/boto/botocore/blob/1.42.36/CHANGELOG.rst
---
 pkgs/development/python-modules/boto3/default.nix    | 7 ++++++-
 pkgs/development/python-modules/botocore/default.nix | 4 ++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
index 020c5fe91503..387edafa1fd1 100644
--- a/pkgs/development/python-modules/boto3/default.nix
+++ b/pkgs/development/python-modules/boto3/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "boto";
     repo = "boto3";
     tag = version;
-    hash = "sha256-H6iCdOw0eFfd4rKhf5VRhWZhPG1ne+TrZYqxpY5R+T4=";
+    hash = "sha256-g/Iu+dXsoZduPoVK5YfRpJaYmg8wj8rflBLOJwfsO54=";
   };
 
   build-system = [
@@ -45,6 +45,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "boto3" ];
 
+  disabledTests = [
+    # Disable slow tests
+    "test_documentation"
+  ];
+
   disabledTestPaths = [
     # Integration tests require networking
     "tests/integration"
diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index 36c1eb51e179..bd1c0b351ecd 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "botocore";
-  version = "1.40.18"; # N.B: if you change this, change boto3 and awscli to a matching version
+  version = "1.42.36"; # N.B: if you change this, change boto3 and awscli to a matching version
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "boto";
     repo = "botocore";
     tag = version;
-    hash = "sha256-m0pmfOzI1mgfthiAShO2oDYlnFqUfDv+FR5X1XlHHkM=";
+    hash = "sha256-vYPSpipYbn1+amx+EeOUynsVxOv9tyuC9boJB7HLq00=";
   };
 
   build-system = [
