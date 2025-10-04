From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-eth-sig-utils: drop
Date: Sat, 04 Oct 2025 04:40:12 +0000
Message-ID: <448432.c3367891522@nixpkgs.nixlore.dev>
In-Reply-To: <448432@nixpkgs.nixlore.dev>
References: <448432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448432#issuecomment-3367891522
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch would fix the build issue. But if it's unmaintained upstream probably best to remove it. Adding this here for posterity.
```diff
diff --git a/pkgs/development/python-modules/py-eth-sig-utils/default.nix b/pkgs/development/python-modules/py-eth-sig-utils/default.nix
index bf95fb2da73f..b076b4551a97 100644
--- a/pkgs/development/python-modules/py-eth-sig-utils/default.nix
+++ b/pkgs/development/python-modules/py-eth-sig-utils/default.nix
@@ -5,6 +5,7 @@
   eth-abi,
   py-ecc,
   pycryptodome,
+  pydantic,
   python,
   rlp,
 }:
@@ -21,18 +22,26 @@ buildPythonPackage rec {
     hash = "sha256-PNvEHH5w2ptntRGzqWrqlbIzJJsT60OXg/Dh5f6Wq9k=";
   };
 
+  patches = [
+    ./fix-eth-abi-v5.patch
+  ];
+
   propagatedBuildInputs = [
     eth-abi
     py-ecc
     pycryptodome
+    pydantic
     rlp
   ];
 
-  # lots of: isinstance() arg 2 must be a type or tuple of types
-  doCheck = false;
+  nativeCheckInputs = [
+    python
+  ];
 
   checkPhase = ''
-    ${python.interpreter} -m unittest
+    runHook preCheck
+    ${python.interpreter} -m unittest discover
+    runHook postCheck
   '';
 
   pythonImportsCheck = [ "py_eth_sig_utils" ];
@@ -42,7 +51,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/rmeissner/py-eth-sig-utils";
     license = licenses.mit;
     maintainers = [ ];
-    # TODO: upstream is stale and doesn't not work with the new `eth-abi` package any more.
-    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/py-eth-sig-utils/fix-eth-abi-v5.patch b/pkgs/development/python-modules/py-eth-sig-utils/fix-eth-abi-v5.patch
new file mode 100644
index 000000000000..37e5128aaa35
--- /dev/null
+++ b/pkgs/development/python-modules/py-eth-sig-utils/fix-eth-abi-v5.patch
@@ -0,0 +1,15 @@
+--- a/py_eth_sig_utils/eip712/encoding.py
++++ b/py_eth_sig_utils/eip712/encoding.py
+@@ -1,5 +1,11 @@
+ from .. import utils
+-from eth_abi import encode_single, encode_abi
++from eth_abi import encode
++
++# Compatibility wrapper for eth-abi v5
++def encode_single(type_string, value):
++    return encode([type_string], [value])
++def encode_abi(type_strings, values):
++    return encode(type_strings, values)
+
+ def create_struct_definition(name, schema):
+     schemaTypes = [ (schemaTyp
```
