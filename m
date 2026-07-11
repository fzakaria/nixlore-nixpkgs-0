From: "Bazyli Cyran" <bazyli@cyran.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pip-chill: 1.0.3 -> 1.0.5
Date: Sat, 11 Jul 2026 08:58:07 +0000
Message-ID: <540681.patch.364c1c11c9af@nixpkgs.nixlore.dev>
In-Reply-To: <540681@nixpkgs.nixlore.dev>
References: <540681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540681/commits/364c1c11c9af72c7c3093e7067b9a7f43d0a804b
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 1.0.3 fails to build due to missing `pkg_resources`.
Version 1.0.5 drops `pkg_resources` and switches to
`importlib.metadata`. This version is released to PyPI and pushed to
GitHub, however it lacks a tag or release on GH, hence the switch to
`fetchPypi`.

This will also unblock build of calibre-web which has pip-chill in its
dependency chain and fails to build right now.
---
 .../python-modules/pip-chill/default.nix        | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pip-chill/default.nix b/pkgs/development/python-modules/pip-chill/default.nix
index af2f90af0b5d..313332565413 100644
--- a/pkgs/development/python-modules/pip-chill/default.nix
+++ b/pkgs/development/python-modules/pip-chill/default.nix
@@ -1,29 +1,25 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchPypi,
   buildPythonPackage,
   setuptools,
   pip,
-  pythonAtLeast,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pip-chill";
-  version = "1.0.3";
+  version = "1.0.5";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "rbanffy";
-    repo = "pip-chill";
-    tag = "v${version}";
-    hash = "sha256-oWq3UWBL5nsCBUkaElashZKvm7pN3StJNubgU++8YFs=";
+  src = fetchPypi {
+    pname = "pip_chill";
+    inherit version;
+    hash = "sha256-55vFFKv+FE8u9SKQ9ZZ30nnLBbQIT6n4FLvlzA6gTBw=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = lib.optionals (pythonAtLeast "3.12") [ setuptools ];
-
   nativeCheckInputs = [
     pip
     pytestCheckHook
@@ -39,7 +35,6 @@ buildPythonPackage rec {
   meta = {
     description = "More relaxed `pip freeze`";
     homepage = "https://github.com/rbanffy/pip-chill";
-    changelog = "https://github.com/rbanffy/pip-chill/releases/tag/v${version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ tochiaha ];
     mainProgram = "pip-chill";
