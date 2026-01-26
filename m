From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python314Packages.scancode-toolkit: 32.4.1 -> 32.5.0
Date: Mon, 26 Jan 2026 11:58:27 +0000
Message-ID: <483963.patch.f552317227fe@nixpkgs.nixlore.dev>
In-Reply-To: <483963@nixpkgs.nixlore.dev>
References: <483963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483963/commits/f552317227feb0e1aa0f9e8e61c54b7ba35bf24e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nexB/scancode-toolkit/blob/v32.5.0/CHANGELOG.rst
---
 .../python-modules/scancode-toolkit/default.nix     | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
index bfde86cd69ab..ffd1f0fcdf90 100644
--- a/pkgs/development/python-modules/scancode-toolkit/default.nix
+++ b/pkgs/development/python-modules/scancode-toolkit/default.nix
@@ -30,6 +30,7 @@
   license-expression,
   lxml,
   markupsafe,
+  multiregex,
   packageurl-python,
   packaging,
   parameter-expansion-patched,
@@ -60,12 +61,13 @@
 
 buildPythonPackage rec {
   pname = "scancode-toolkit";
-  version = "32.4.1";
+  version = "32.5.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-qZUILeB1lGv0V9Uq81/aOI9pJTtayfZH/O5kwNnpf28=";
+    pname = "scancode_toolkit";
+    inherit version;
+    hash = "sha256-WXAZCk0aRmKb1UU1ud95mZFHAMC9U+gDRd9w7TZTVSA=";
   };
 
   dontConfigure = true;
@@ -101,6 +103,7 @@ buildPythonPackage rec {
     license-expression
     lxml
     markupsafe
+    multiregex
     packageurl-python
     packaging
     parameter-expansion-patched
@@ -126,9 +129,7 @@ buildPythonPackage rec {
     xmltodict
   ];
 
-  nativeBuildInputs = [
-    writableTmpDirAsHomeHook
-  ];
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
