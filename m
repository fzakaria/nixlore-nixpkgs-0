From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.mypy-boto3-builder: 8.11.0 -> 8.12.0
Date: Tue, 25 Nov 2025 09:51:06 +0000
Message-ID: <464867.patch.817af26d7f43@nixpkgs.nixlore.dev>
In-Reply-To: <464867@nixpkgs.nixlore.dev>
References: <464867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464867/commits/817af26d7f43f5471900e6339f0f431edeba8b82
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/youtype/mypy_boto3_builder/releases/tag/8.12.0
---
 .../python-modules/mypy-boto3-builder/default.nix     | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3-builder/default.nix b/pkgs/development/python-modules/mypy-boto3-builder/default.nix
index 532c9a93b5de..6cfaac43bcfd 100644
--- a/pkgs/development/python-modules/mypy-boto3-builder/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3-builder/default.nix
@@ -11,7 +11,6 @@
   prompt-toolkit,
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
   questionary,
   requests-mock,
   requests,
@@ -22,21 +21,19 @@
 
 buildPythonPackage rec {
   pname = "mypy-boto3-builder";
-  version = "8.11.0";
+  version = "8.12.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "youtype";
     repo = "mypy_boto3_builder";
     tag = version;
-    hash = "sha256-7NrN42DcM+NNTjRnOdDzPBTKFRex8Ph4bVjdVgJa4Po=";
+    hash = "sha256-ZpZ//vFFxW1o9dEaCuO/8UHYM6lExvktYeNIiSrXR0Y=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'version = "8.10.1"' 'version = "${version}"'
+      --replace-fail 'version = "8.11.0"' 'version = "${version}"'
   '';
 
   build-system = [ setuptools ];
@@ -74,7 +71,7 @@ buildPythonPackage rec {
   meta = {
     description = "Type annotations builder for boto3";
     homepage = "https://github.com/youtype/mypy_boto3_builder";
-    changelog = "https://github.com/youtype/mypy_boto3_builder/releases/tag/${version}";
+    changelog = "https://github.com/youtype/mypy_boto3_builder/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "mypy_boto3_builder";
