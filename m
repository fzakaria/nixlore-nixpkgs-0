From: "cybermanu84" <cybermanu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.ccxt: init at 4.5.20
Date: Mon, 24 Nov 2025 21:47:54 +0000
Message-ID: <464708.patch.3a3643efba0f@nixpkgs.nixlore.dev>
In-Reply-To: <464708@nixpkgs.nixlore.dev>
References: <464708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464708/commits/3a3643efba0f71c6ac2f8821c6bdd00f9233b52f
X-GitHub-Login: cybermanu84
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ccxt/default.nix           | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 22 +++++---
 2 files changed, 68 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/python-modules/ccxt/default.nix

diff --git a/pkgs/development/python-modules/ccxt/default.nix b/pkgs/development/python-modules/ccxt/default.nix
new file mode 100644
index 000000000000..c51463826931
--- /dev/null
+++ b/pkgs/development/python-modules/ccxt/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, setuptools
+, requests
+, certifi
+, aiohttp
+, cryptography
+, aiodns
+, yarl
+, typing-extensions
+, coincurve
+}:
+
+buildPythonPackage rec {
+  pname = "ccxt";
+  version = "4.5.20";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-IjE+SAv81t9RlsDt9HxuWTeTwzk/DgAsywb110pWzdE=";
+  };
+
+  postPatch = ''
+    sed -i '/with open(readme/,/long_description = f.read()/d' setup.py
+    sed -i 's/long_description=long_description,/long_description="CCXT - Cryptocurrency Trading Library",/' setup.py
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    certifi
+    aiohttp
+    cryptography
+    aiodns
+    yarl
+    typing-extensions
+    coincurve
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "ccxt" ];
+
+  meta = {
+    description = "Cryptocurrency trading library";
+    homepage = "https://github.com/ccxt/ccxt";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 52102aced862..dec534cb4645 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2457,6 +2457,8 @@ self: super: with self; {
 
   cccolutils = callPackage ../development/python-modules/cccolutils { krb5-c = pkgs.krb5; };
 
+  ccxt = callPackage ../development/python-modules/ccxt { };
+
   cdcs = callPackage ../development/python-modules/cdcs { };
 
   cddlparser = callPackage ../development/python-modules/cddlparser { };
@@ -18973,18 +18975,20 @@ self: super: with self; {
     lib.mapAttrs
       (
         name: grammarDrv:
-        callPackage ../development/python-modules/tree-sitter-grammars { inherit name grammarDrv; }
+          callPackage ../development/python-modules/tree-sitter-grammars { inherit name grammarDrv; }
       )
       (
         # Filtering grammars not compatible with current py-tree-sitter version
-        lib.filterAttrs (
-          name: value:
-          !(builtins.elem name [
-            "tree-sitter-go-template"
-            "tree-sitter-sql"
-            "tree-sitter-templ"
-          ])
-        ) pkgs.tree-sitter.builtGrammars
+        lib.filterAttrs
+          (
+            name: value:
+              !(builtins.elem name [
+                "tree-sitter-go-template"
+                "tree-sitter-sql"
+                "tree-sitter-templ"
+              ])
+          )
+          pkgs.tree-sitter.builtGrammars
       )
   );
 
