From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.flake8-bugbear: modernize
Date: Sat, 25 Oct 2025 05:20:14 +0000
Message-ID: <455456.patch.cb915ed4ff6e@nixpkgs.nixlore.dev>
In-Reply-To: <455456@nixpkgs.nixlore.dev>
References: <455456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455456/commits/cb915ed4ff6e2d51fe133c912133373190b5188c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flake8-bugbear/default.nix       | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/flake8-bugbear/default.nix b/pkgs/development/python-modules/flake8-bugbear/default.nix
index 7322c6a0a3a3..265a76820dc5 100644
--- a/pkgs/development/python-modules/flake8-bugbear/default.nix
+++ b/pkgs/development/python-modules/flake8-bugbear/default.nix
@@ -8,14 +8,13 @@
   pythonOlder,
   hypothesis,
   hypothesmith,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "flake8-bugbear";
   version = "25.10.21";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
@@ -24,7 +23,9 @@ buildPythonPackage rec {
     hash = "sha256-4ZTi1w+L0M6LCB4G+OxHBnUV0f6s/JPY6tKOt1zh7So=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     attrs
     flake8
   ];
@@ -36,10 +37,12 @@ buildPythonPackage rec {
     hypothesmith
   ];
 
+  pythonImportsCheck = [ "bugbear" ];
+
   meta = with lib; {
     description = "Plugin for Flake8 to find bugs and design problems";
     homepage = "https://github.com/PyCQA/flake8-bugbear";
-    changelog = "https://github.com/PyCQA/flake8-bugbear/blob/${version}/README.rst#change-log";
+    changelog = "https://github.com/PyCQA/flake8-bugbear/blob/${src.tag}/README.rst#change-log";
     longDescription = ''
       A plugin for flake8 finding likely bugs and design problems in your
       program.
