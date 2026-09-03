From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xml2rfc: 3.33.0 -> 3.34.0
Date: Thu, 03 Sep 2026 06:44:57 +0000
Message-ID: <559402.patch.8ad634277cc4@nixpkgs.nixlore.dev>
In-Reply-To: <559402@nixpkgs.nixlore.dev>
References: <559402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559402/commits/8ad634277cc43a972bd33e71614152a137753cf6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ietf-tools/xml2rfc/blob/v3.34.0/CHANGELOG.md
---
 pkgs/development/python-modules/xml2rfc/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xml2rfc/default.nix b/pkgs/development/python-modules/xml2rfc/default.nix
index 7ff247d4c4d6..f7d9172bdd6e 100644
--- a/pkgs/development/python-modules/xml2rfc/default.nix
+++ b/pkgs/development/python-modules/xml2rfc/default.nix
@@ -9,10 +9,12 @@
   intervaltree,
   jinja2,
   lxml,
+  natsort,
   platformdirs,
   pycairo,
   pycountry,
   pypdf,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
   python-fontconfig,
   pyyaml,
@@ -23,16 +25,18 @@
 
 buildPythonPackage rec {
   pname = "xml2rfc";
-  version = "3.33.0";
+  version = "3.34.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ietf-tools";
     repo = "xml2rfc";
     tag = "v${version}";
-    hash = "sha256-eoTuA4OJjqJGRP+uRi2TMWfS3yrCCUPIKI2uNPnjqcA=";
+    hash = "sha256-O5S1jeNOa1Lrv1wJpqpexDjghFkEiQqI9tYGGlpbRi4=";
   };
 
+  pythonRelaxDeps = [ "lxml" ];
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace-fail "SHELL := /bin/bash" "SHELL := bash" \
@@ -41,7 +45,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [ "lxml" ];
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   dependencies = [
     configargparse
@@ -50,6 +54,7 @@ buildPythonPackage rec {
     intervaltree
     jinja2
     lxml
+    natsort
     platformdirs
     pycountry
     pypdf
