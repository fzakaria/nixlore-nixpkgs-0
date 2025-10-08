From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python313Packages.dvc-objects: modernize
Date: Wed, 08 Oct 2025 16:21:15 +0000
Message-ID: <449983.patch.f1c7e4ac62b5@nixpkgs.nixlore.dev>
In-Reply-To: <449983@nixpkgs.nixlore.dev>
References: <449983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449983/commits/f1c7e4ac62b5f19543bf74884d569ac8e29821d2
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc-objects/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-objects/default.nix b/pkgs/development/python-modules/dvc-objects/default.nix
index 4e2404004b12..a2a504e6be54 100644
--- a/pkgs/development/python-modules/dvc-objects/default.nix
+++ b/pkgs/development/python-modules/dvc-objects/default.nix
@@ -3,11 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
   fsspec,
-  funcy,
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
   reflink,
   setuptools-scm,
   shortuuid,
@@ -18,8 +16,6 @@ buildPythonPackage rec {
   version = "5.1.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "iterative";
     repo = "dvc-objects";
@@ -32,9 +28,9 @@ buildPythonPackage rec {
       --replace " --benchmark-skip" ""
   '';
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ fsspec ] ++ lib.optionals (pythonOlder "3.12") [ funcy ];
+  dependencies = [ fsspec ];
 
   nativeCheckInputs = [
     pytest-asyncio
