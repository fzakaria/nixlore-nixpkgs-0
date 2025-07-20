From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] python3Pacakges.py-ecc: 7.0.0 -> 8.0.0
Date: Sun, 20 Jul 2025 09:38:43 +0000
Message-ID: <426863.patch.978e4370d9f0@nixpkgs.nixlore.dev>
In-Reply-To: <426863@nixpkgs.nixlore.dev>
References: <426863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426863/commits/978e4370d9f040f0a57662def5370d430105a2fe
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-ecc/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/py-ecc/default.nix b/pkgs/development/python-modules/py-ecc/default.nix
index 6ee5b0534673..d39204e9dd92 100644
--- a/pkgs/development/python-modules/py-ecc/default.nix
+++ b/pkgs/development/python-modules/py-ecc/default.nix
@@ -9,11 +9,12 @@
   pythonAtLeast,
   pythonOlder,
   setuptools,
+  pydantic,
 }:
 
 buildPythonPackage rec {
   pname = "py-ecc";
-  version = "7.0.0";
+  version = "8.0.0";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -21,7 +22,7 @@ buildPythonPackage rec {
     owner = "ethereum";
     repo = "py_ecc";
     rev = "v${version}";
-    hash = "sha256-DKe+bI1GEzXg4Y4n5OA1/hWYz9L3X1AvaOFPEnCaAfs=";
+    hash = "sha256-4nmmX4TuErHxIDrBi+Ppr+4vuE7dSeqf8OqOxtqb3sY=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -32,7 +33,10 @@ buildPythonPackage rec {
     eth-utils
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pydantic
+  ];
 
   disabledTests = lib.optionals (pythonAtLeast "3.12") [
     # https://github.com/ethereum/py_ecc/issues/133
@@ -44,6 +48,7 @@ buildPythonPackage rec {
     "test_pairing_negative_G1"
     "test_pairing_negative_G2"
     "test_pairing_output_order"
+    "test_install_local_wheel"
   ];
 
   pythonImportsCheck = [ "py_ecc" ];
