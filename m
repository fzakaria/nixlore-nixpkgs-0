From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.stop-words: 2018.7.23 -> 2025.11.4
Date: Wed, 21 Jan 2026 17:42:05 +0000
Message-ID: <482364.patch.2b1dfccfe891@nixpkgs.nixlore.dev>
In-Reply-To: <482364@nixpkgs.nixlore.dev>
References: <482364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482364/commits/2b1dfccfe891302c76507dedc8fd40fc6f28972b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 .../python-modules/stop-words/default.nix        | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/stop-words/default.nix b/pkgs/development/python-modules/stop-words/default.nix
index ead093cd5622..996f9745fb0d 100644
--- a/pkgs/development/python-modules/stop-words/default.nix
+++ b/pkgs/development/python-modules/stop-words/default.nix
@@ -3,22 +3,26 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
-  unittestCheckHook,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "stop-words";
-  version = "2018.7.23";
+  version = "2025.11.4";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-bfOtX13ml9qkN+REXIbHNgTmvBON0NwPrFVmSqTmsD4=";
+    pname = "stop_words";
+    inherit version;
+    hash = "sha256-BFkHK1SxHkOm+0xbBb2ofSrM/E8UwWl5dPNzmvD3tD0=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  doCheck = false; # no tests
 
   pythonImportsCheck = [ "stop_words" ];
 
