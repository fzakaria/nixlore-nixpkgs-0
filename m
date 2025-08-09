From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pymavlink: 2.4.43 -> 2.4.49
Date: Sat, 09 Aug 2025 10:11:07 +0000
Message-ID: <432228.patch.1818bba0c8b1@nixpkgs.nixlore.dev>
In-Reply-To: <432228@nixpkgs.nixlore.dev>
References: <432228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432228/commits/1818bba0c8b1f886a1736f8f288ed1b0d6e8be06
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ArduPilot/pymavlink/releases/tag/2.4.49
---
 .../python-modules/pymavlink/default.nix      | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pymavlink/default.nix b/pkgs/development/python-modules/pymavlink/default.nix
index fda09c5f6a49..01e362ba1241 100644
--- a/pkgs/development/python-modules/pymavlink/default.nix
+++ b/pkgs/development/python-modules/pymavlink/default.nix
@@ -1,23 +1,30 @@
 {
   lib,
   buildPythonPackage,
+  cython,
+  fastcrc,
   fetchPypi,
-  future,
   lxml,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pymavlink";
-  version = "2.4.43";
-  format = "setuptools";
+  version = "2.4.49";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-IcShujVcBXQtKvQVEFdtbgjboNd2AunqY1MxzQdV7nY=";
+    hash = "sha256-188Q1VktA4oYqpcnERd+u4i+IUPvzCWN9jCwUT6dosI=";
   };
 
-  propagatedBuildInputs = [
-    future
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  dependencies = [
+    fastcrc
     lxml
   ];
 
@@ -32,6 +39,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python MAVLink interface and utilities";
     homepage = "https://github.com/ArduPilot/pymavlink";
+    changelog = "https://github.com/ArduPilot/pymavlink/releases/tag/${version}";
     license = with licenses; [
       lgpl3Plus
       mit
