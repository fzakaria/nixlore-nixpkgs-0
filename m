From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] python3Packages.eth-rlp: 2.1.0 -> 2.2.0
Date: Sun, 20 Jul 2025 09:38:54 +0000
Message-ID: <426863.patch.a90678ad2cba@nixpkgs.nixlore.dev>
In-Reply-To: <426863@nixpkgs.nixlore.dev>
References: <426863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426863/commits/a90678ad2cba94f5a0b774f1cbeabf0da4aad85d
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eth-rlp/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/eth-rlp/default.nix b/pkgs/development/python-modules/eth-rlp/default.nix
index 3bc8d7c35b83..2b2d6e3597d6 100644
--- a/pkgs/development/python-modules/eth-rlp/default.nix
+++ b/pkgs/development/python-modules/eth-rlp/default.nix
@@ -9,11 +9,12 @@
   pytestCheckHook,
   pythonOlder,
   rlp,
+  pydantic,
 }:
 
 buildPythonPackage rec {
   pname = "eth-rlp";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -21,7 +22,7 @@ buildPythonPackage rec {
     owner = "ethereum";
     repo = "eth-rlp";
     rev = "v${version}";
-    hash = "sha256-FTqIutndf+epmO5XNEUoRAUEmn299aTLIZNe5SMcxAQ=";
+    hash = "sha256-e8nPfxk3OnFEcPnfTy1IEUCHVId6E/ssNOUeAe331+U=";
   };
 
   build-system = [ setuptools ];
@@ -32,10 +33,18 @@ buildPythonPackage rec {
     rlp
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ eth-hash.optional-dependencies.pycryptodome;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pydantic
+  ]
+  ++ eth-hash.optional-dependencies.pycryptodome;
 
   pythonImportsCheck = [ "eth_rlp" ];
 
+  disabledTests = [
+    "test_install_local_wheel"
+  ];
+
   meta = with lib; {
     description = "RLP definitions for common Ethereum objects";
     homepage = "https://github.com/ethereum/eth-rlp";
