From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jenkinsapi: 0.3.17 -> 0.3.23
Date: Sun, 27 Sep 2026 20:26:35 +0000
Message-ID: <567629.patch.38a640953eaf@nixpkgs.nixlore.dev>
In-Reply-To: <567629@nixpkgs.nixlore.dev>
References: <567629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567629/commits/38a640953eafa80cd188cd9e23c3596f189b6ad3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pycontribs/jenkinsapi/releases/tag/0.3.23
---
 .../python-modules/jenkinsapi/default.nix     | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/jenkinsapi/default.nix b/pkgs/development/python-modules/jenkinsapi/default.nix
index 2fd4d7167762..a76f2192498a 100644
--- a/pkgs/development/python-modules/jenkinsapi/default.nix
+++ b/pkgs/development/python-modules/jenkinsapi/default.nix
@@ -2,55 +2,55 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  docker,
   hatchling,
   mock,
+  pyprojectVersionPatchHook,
   pytest-mock,
+  pytest-xdist,
   pytestCheckHook,
   pytz,
   requests,
-  six,
 }:
 
 buildPythonPackage rec {
   pname = "jenkinsapi";
-  version = "0.3.17";
+  version = "0.3.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pycontribs";
     repo = "jenkinsapi";
     tag = version;
-    hash = "sha256-1dTcT84cDpP9V4tVrgW2MTYx4jQj0/tZiAuakC+orUQ=";
+    hash = "sha256-NtILbbXu4dtYda28WaFiGkICf0bOmVMKOOnnrHptxsg=";
   };
 
-  build-system = [
-    hatchling
-  ];
+  build-system = [ hatchling ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   dependencies = [
     pytz
     requests
-    six
   ];
 
   nativeCheckInputs = [
+    docker
     mock
     pytest-mock
+    pytest-xdist
     pytestCheckHook
   ];
 
   # don't run tests that try to spin up jenkins
   disabledTests = [ "systests" ];
 
-  pythonImportsCheck = [
-    "jenkinsapi"
-    "jenkinsapi.utils"
-    "jenkinsapi.utils.jenkins_launcher"
-  ];
+  pythonImportsCheck = [ "jenkinsapi" ];
 
   meta = {
     description = "Python API for accessing resources on a Jenkins continuous-integration server";
     homepage = "https://github.com/salimfadhley/jenkinsapi";
+    changelog = "https://github.com/pycontribs/jenkinsapi/releases/tag/${src.tag}";
     maintainers = with lib.maintainers; [
       de11n
       despsyched
