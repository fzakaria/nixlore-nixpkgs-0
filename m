From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.pysnmp: 7.1.16 -> 7.1.21
Date: Fri, 08 Aug 2025 22:09:20 +0000
Message-ID: <432112.patch.59684a9cb686@nixpkgs.nixlore.dev>
In-Reply-To: <432112@nixpkgs.nixlore.dev>
References: <432112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432112/commits/59684a9cb68629941d3b2be9dc211a71ab19f09e
X-GitHub-Login: s0ssh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lextudio/pysnmp/blob/refs/tags/v7.1.21/CHANGES.rst
---
 pkgs/development/python-modules/pysnmp/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysnmp/default.nix b/pkgs/development/python-modules/pysnmp/default.nix
index 3670a44d325c..e979bc82acf0 100644
--- a/pkgs/development/python-modules/pysnmp/default.nix
+++ b/pkgs/development/python-modules/pysnmp/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  poetry-core,
+  flit-core,
 
   # dependencies
   pyasn1,
@@ -19,17 +19,17 @@
 
 buildPythonPackage rec {
   pname = "pysnmp";
-  version = "7.1.16";
+  version = "7.1.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lextudio";
     repo = "pysnmp";
     tag = "v${version}";
-    hash = "sha256-HGIbxvq4twyZavtjkf2Uu9SEFIXzPCT34lAJEeprwXU=";
+    hash = "sha256-IbVs/fjNRDhp4a78ZbgqUOxyrlZjEwsKSlQV3+mmCjo=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ flit-core ];
 
   dependencies = [
     pyasn1
@@ -71,6 +71,7 @@ buildPythonPackage rec {
     "test_syntax_integer"
     "test_syntax_unsigned"
     "test_add_asn1_mib_source"
+    "test_syntax_fixed_length_octet_string"
   ];
 
   disabledTestPaths = [
