From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docling-jobkit: 1.8.1 -> 1.12.1
Date: Thu, 09 Oct 2025 02:51:46 +0000
Message-ID: <450153.patch.88d035d6a54c@nixpkgs.nixlore.dev>
In-Reply-To: <450153@nixpkgs.nixlore.dev>
References: <450153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450153/commits/88d035d6a54c938d1e81ee40fc83fee8d6cf19c7
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-jobkit/default.nix | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/docling-jobkit/default.nix b/pkgs/development/python-modules/docling-jobkit/default.nix
index c4157254da97..81e845b953d3 100644
--- a/pkgs/development/python-modules/docling-jobkit/default.nix
+++ b/pkgs/development/python-modules/docling-jobkit/default.nix
@@ -6,22 +6,22 @@
 
   # build-system
   hatchling,
-  poetry-core,
 
   # dependencies
   docling,
+  pydantic,
   pydantic-settings,
   typer,
   boto3,
   pandas,
-  fastparquet,
-  pyarrow,
   httpx,
 
   # optional dependencies
   ray,
   rq,
   msgpack,
+  google-api-python-client,
+  google-auth-oauthlib,
 
   # tests
   pytestCheckHook,
@@ -31,29 +31,27 @@
 
 buildPythonPackage rec {
   pname = "docling-jobkit";
-  version = "1.8.1";
+  version = "1.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-jobkit";
     tag = "v${version}";
-    hash = "sha256-9DzQY/XMmx/8XP1bMYZYl+Bp7AVcYfuv3MtO6lvQ/24=";
+    hash = "sha256-uFISZDwj2F9O+3QQiOBApwaPD5ac8C+m+jm9o7SOBnI=";
   };
 
   build-system = [
     hatchling
-    poetry-core
   ];
 
   dependencies = [
     docling
+    pydantic
     pydantic-settings
     typer
     boto3
     pandas
-    fastparquet
-    pyarrow
     httpx
   ];
 
@@ -63,12 +61,16 @@ buildPythonPackage rec {
       rq
       msgpack
     ];
+    gdrive = [
+      google-api-python-client
+      google-auth-oauthlib
+    ];
   };
 
   pythonRelaxDeps = [
     "boto3"
     "pandas"
-    "pyarrow"
+    "pydantic"
   ];
 
   pythonImportsCheck = [
@@ -102,6 +104,6 @@ buildPythonPackage rec {
     description = "Running a distributed job processing documents with Docling";
     homepage = "https://github.com/docling-project/docling-jobkit";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ codgician ];
+    maintainers = [ ];
   };
 }
