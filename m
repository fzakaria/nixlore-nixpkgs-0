From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.docplex: 2.29.245 -> 2.30.251
Date: Sat, 09 Aug 2025 09:41:40 +0000
Message-ID: <432221.patch.1a48addf9243@nixpkgs.nixlore.dev>
In-Reply-To: <432221@nixpkgs.nixlore.dev>
References: <432221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432221/commits/1a48addf92430991f82e6874f9cef1eed37934db
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/docplex/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/docplex/default.nix b/pkgs/development/python-modules/docplex/default.nix
index 2095590adb2c..f28c1e99cd68 100644
--- a/pkgs/development/python-modules/docplex/default.nix
+++ b/pkgs/development/python-modules/docplex/default.nix
@@ -2,22 +2,19 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPy27,
   setuptools,
-  futures ? null,
   docloud,
   requests,
 }:
 
 buildPythonPackage rec {
   pname = "docplex";
-  version = "2.29.245";
+  version = "2.30.251";
   pyproject = true;
 
-  # No source available from official repo
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-pCb+P6WQUPX+dzFfe6Hcfao1fH2NDtBmpYNWRx2FPko=";
+    hash = "sha256-ZQMhn1tRJ1p+TnfKQzKQOw+Akl0gUDCkjT9qp8oNvyo=";
   };
 
   postPatch = ''
@@ -27,13 +24,14 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     docloud
     requests
-  ]
-  ++ lib.optional isPy27 futures;
+  ];
 
+  # PypI release does not include tests
   doCheck = false;
+
   pythonImportsCheck = [ "docplex" ];
 
   meta = with lib; {
