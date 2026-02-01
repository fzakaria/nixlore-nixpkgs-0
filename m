From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.parsel: 1.10.0 -> 1.11.0
Date: Sun, 01 Feb 2026 01:22:29 +0000
Message-ID: <485796.patch.00e386641b00@nixpkgs.nixlore.dev>
In-Reply-To: <485796@nixpkgs.nixlore.dev>
References: <485796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485796/commits/00e386641b00755a646cfc1e67f57d2187371ce4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/scrapy/parsel/blob/v1.11.0/NEWS
---
 pkgs/development/python-modules/parsel/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/parsel/default.nix b/pkgs/development/python-modules/parsel/default.nix
index c4f3ec9685ad..84b2b61c8b69 100644
--- a/pkgs/development/python-modules/parsel/default.nix
+++ b/pkgs/development/python-modules/parsel/default.nix
@@ -3,26 +3,27 @@
   buildPythonPackage,
   cssselect,
   fetchPypi,
+  hatchling,
   jmespath,
   lxml,
   packaging,
   psutil,
   pytestCheckHook,
-  setuptools,
+  sybil,
   w3lib,
 }:
 
 buildPythonPackage rec {
   pname = "parsel";
-  version = "1.10.0";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-FPF9uVWfUbQzV7nf5DzshwqO+16khXq7Yk7G/4DYoIA=";
+    hash = "sha256-WSX+CH6xb8QEp+2R4x4sHiqbIw2ktk802BNYwNDifog=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     cssselect
@@ -35,6 +36,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     psutil
     pytestCheckHook
+    sybil
   ];
 
   pythonImportsCheck = [ "parsel" ];
