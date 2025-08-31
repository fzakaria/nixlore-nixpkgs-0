From: "dylan" <dylan@marimo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.loro: 1.5.4 -> 1.6.0
Date: Sun, 31 Aug 2025 17:16:34 +0000
Message-ID: <438968.patch.044c124f25d9@nixpkgs.nixlore.dev>
In-Reply-To: <438968@nixpkgs.nixlore.dev>
References: <438968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438968/commits/044c124f25d963656a46799b36cb93cd7ccebb87
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/loro/default.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/loro/default.nix b/pkgs/development/python-modules/loro/default.nix
index ea6bb82e50cb..d44bac2fc91b 100644
--- a/pkgs/development/python-modules/loro/default.nix
+++ b/pkgs/development/python-modules/loro/default.nix
@@ -8,18 +8,17 @@
 
 buildPythonPackage rec {
   pname = "loro";
-  version = "1.5.4";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vC1SLkwCkiytZe9d9t1OH+Vd360657XxdU81bM9C9jk=";
+    hash = "sha256-9UO4XHf3Nm3yFi3hwA490sLHUXG36WcM/8C2rFYdcpM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    name = "${pname}-${version}";
-    hash = "sha256-cjIHU2aMxkYMoulePmxFhuZrqMbnOkEL+Ar75+KCVFw=";
+    inherit pname version src;
+    hash = "sha256-sTJ2jA/TLoVp7UTC2YMKzuJi1SxldG8gj3YGPbVco5s=";
   };
 
   build-system = [
@@ -31,12 +30,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # Upstream test has hardcoded version and is rarely updated.
-    # See https://github.com/loro-dev/loro-py/issues/19
-    "test_version"
-  ];
-
   meta = {
     description = "Data collaborative and version-controlled JSON with CRDTs";
     homepage = "https://github.com/loro-dev/loro-py";
