From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.sniffio: modernize
Date: Sat, 02 May 2026 16:41:46 +0000
Message-ID: <515908.patch.45bbe37094ec@nixpkgs.nixlore.dev>
In-Reply-To: <515908@nixpkgs.nixlore.dev>
References: <515908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515908/commits/45bbe37094ec494067cf45692cbb1babb6c8e944
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sniffio/default.nix        | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/sniffio/default.nix b/pkgs/development/python-modules/sniffio/default.nix
index 4908346c2e59..6433bc08c12a 100644
--- a/pkgs/development/python-modules/sniffio/default.nix
+++ b/pkgs/development/python-modules/sniffio/default.nix
@@ -1,24 +1,20 @@
 {
-  buildPythonPackage,
   lib,
+  buildPythonPackage,
+  curio,
   fetchPypi,
-  setuptools,
-  setuptools-scm,
-  glibcLocales,
-  isPy3k,
   pytestCheckHook,
-  curio,
+  setuptools-scm,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sniffio";
   version = "1.3.1";
   pyproject = true;
 
-  disabled = !isPy3k;
-
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-9DJO3GcKD0l1CoG4lfNcOtuEPMpG8FMPefwbq7I3idw=";
   };
 
@@ -27,16 +23,17 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  buildInputs = [ glibcLocales ];
-
   nativeCheckInputs = [
     curio
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [ "sniffio" ];
+
   meta = {
+    description = "Sniff out which async library your code is running under";
     homepage = "https://github.com/python-trio/sniffio";
     license = lib.licenses.asl20;
-    description = "Sniff out which async library your code is running under";
+    maintainers = [ ];
   };
-}
+})
