From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.auditwheel: 6.7.0 -> 6.8.2
Date: Thu, 01 Oct 2026 23:02:04 +0000
Message-ID: <569220.patch.717769aacbe0@nixpkgs.nixlore.dev>
In-Reply-To: <569220@nixpkgs.nixlore.dev>
References: <569220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569220/commits/717769aacbe02b32c132cb40df26f9261ca0badd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pypa/auditwheel/blob/6.8.2/CHANGELOG.md
---
 pkgs/development/python-modules/auditwheel/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/auditwheel/default.nix b/pkgs/development/python-modules/auditwheel/default.nix
index 72d4fbd8722d..9c5b5aa81f7a 100644
--- a/pkgs/development/python-modules/auditwheel/default.nix
+++ b/pkgs/development/python-modules/auditwheel/default.nix
@@ -2,11 +2,12 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  setuptools-scm,
-  pyelftools,
+  jsonschema,
   packaging,
   pretend,
+  pyelftools,
   pytestCheckHook,
+  setuptools-scm,
   # non-python dependencies
   bzip2,
   gnutar,
@@ -16,12 +17,12 @@
 
 buildPythonPackage rec {
   pname = "auditwheel";
-  version = "6.7.0";
+  version = "6.8.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-cKpP6OJNRH6ftHCC8KoN4ta96Kqpu/5RcCAyjOqA4PE=";
+    hash = "sha256-0AfE/YycS1ETaQqwsVngXFqpstMbae/ECHWCbMCVWUs=";
   };
 
   build-system = [ setuptools-scm ];
@@ -32,6 +33,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    jsonschema
     pretend
     pytestCheckHook
   ];
