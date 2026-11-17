From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.multidict: 6.7.1 -> 7.2.1
Date: Tue, 17 Nov 2026 09:42:01 +0000
Message-ID: <589427.patch.fa8f5fffec1e@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/fa8f5fffec1e3cdc13a1266679fa3a8803e9ffc7
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aio-libs/multidict/blob/v7.2.1/CHANGES.rst
---
 pkgs/development/python-modules/multidict/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multidict/default.nix b/pkgs/development/python-modules/multidict/default.nix
index 19132ab29cd2..2dcc7e18bd72 100644
--- a/pkgs/development/python-modules/multidict/default.nix
+++ b/pkgs/development/python-modules/multidict/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "multidict";
-  version = "6.7.1";
+  version = "7.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "multidict";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HOQRfSxf0+HeXsV4ShwfUDjNVyg2SjNuE157JLRlAL0=";
+    hash = "sha256-qxBtZg04UED64H5QRBb1Hw5O3pY4I/Jy/N7HamgwKzM=";
   };
 
   postPatch = ''
@@ -43,6 +43,11 @@ buildPythonPackage (finalAttrs: {
     pytest-cov-stub
   ];
 
+  disabledTests = [
+    # coverage
+    "test_leak"
+  ];
+
   preCheck = ''
     # import from $out
     rm -r multidict
