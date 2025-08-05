From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python3Packages.tld: 0.13 -> 0.13.1
Date: Tue, 05 Aug 2025 02:51:19 +0000
Message-ID: <431074.patch.7c1e038c2918@nixpkgs.nixlore.dev>
In-Reply-To: <431074@nixpkgs.nixlore.dev>
References: <431074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431074/commits/7c1e038c291851ed656a06e2876a71e8d09df495
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/barseghyanartur/tld/blob/0.13.1/CHANGELOG.rst

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/tld/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tld/default.nix b/pkgs/development/python-modules/tld/default.nix
index 767651e322df..c07115722106 100644
--- a/pkgs/development/python-modules/tld/default.nix
+++ b/pkgs/development/python-modules/tld/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "tld";
-  version = "0.13";
+  version = "0.13.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-k93l4cBL3xhEl26uRAcGN50h9KsjW3PAXXSD4HT7Vik=";
+    hash = "sha256-dewAk2y89WT2c2HEFxM2NEC2xO8PDBWStbD75ywXo1A=";
   };
 
   nativeCheckInputs = [
@@ -31,6 +31,8 @@ buildPythonPackage rec {
     faker
   ];
 
+  doCheck = false; # missing pytest-codeblock
+
   # These tests require network access, but disabledTestPaths doesn't work.
   # the file needs to be `import`ed by another Python test file, so it
   # can't simply be removed.
