From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.multiaddr: rename from py-multiaddr
Date: Wed, 17 Jun 2026 20:52:04 +0000
Message-ID: <532778.patch.b973eed9ea1a@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/b973eed9ea1a3680d38353c7cf5b767e81a2c17c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project name (e.g. on PyPI) is multiaddr.
---
 .../python-modules/ipfshttpclient/default.nix |  4 +-
 .../python-modules/multiaddr/default.nix      | 72 +++++++++++++++++++
 .../python-modules/py-multiaddr/default.nix   | 72 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 77 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/development/python-modules/multiaddr/default.nix
 delete mode 100644 pkgs/development/python-modules/py-multiaddr/default.nix

diff --git a/pkgs/development/python-modules/ipfshttpclient/default.nix b/pkgs/development/python-modules/ipfshttpclient/default.nix
index bcfab5aceb59..4e1d3160fab9 100644
--- a/pkgs/development/python-modules/ipfshttpclient/default.nix
+++ b/pkgs/development/python-modules/ipfshttpclient/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   flit-core,
   python,
-  py-multiaddr,
+  multiaddr,
   requests,
   pytestCheckHook,
   pytest-cov-stub,
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [ flit-core ];
 
   propagatedBuildInputs = [
-    py-multiaddr
+    multiaddr
     requests
   ];
 
diff --git a/pkgs/development/python-modules/multiaddr/default.nix b/pkgs/development/python-modules/multiaddr/default.nix
new file mode 100644
index 000000000000..7f9849778956
--- /dev/null
+++ b/pkgs/development/python-modules/multiaddr/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  base58,
+  buildPythonPackage,
+  fetchFromGitHub,
+  idna,
+  netaddr,
+  py-cid,
+  py-multicodec,
+  trio,
+  pytestCheckHook,
+  setuptools,
+  psutil,
+  varint,
+  dnspython,
+  trio-typing,
+}:
+
+buildPythonPackage rec {
+  pname = "multiaddr";
+  version = "0.0.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "multiformats";
+    repo = "py-multiaddr";
+    tag = "v${version}";
+    hash = "sha256-mlHcuLVtczp3APXJFkWbjeY7xU39eFERa8hhiOEwBSU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    varint
+    base58
+    netaddr
+    dnspython
+    trio-typing
+    trio
+    idna
+    py-cid
+    psutil
+    py-multicodec
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "multiaddr" ];
+
+  disabledTests = [
+    # Test is outdated
+    "test_resolve_cancellation_with_error"
+    # AssertionError
+    "test_ipv4_wildcard"
+  ];
+
+  disabledTestPaths = [
+    # Tests require network access
+    "tests/test_resolvers.py"
+  ];
+
+  meta = {
+    description = "Composable and future-proof network addresses";
+    homepage = "https://github.com/multiformats/py-multiaddr";
+    changelog = "https://github.com/multiformats/py-multiaddr/releases/tag/${src.tag}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ Luflosi ];
+  };
+}
diff --git a/pkgs/development/python-modules/py-multiaddr/default.nix b/pkgs/development/python-modules/py-multiaddr/default.nix
deleted file mode 100644
index 9b002fd4058e..000000000000
--- a/pkgs/development/python-modules/py-multiaddr/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  base58,
-  buildPythonPackage,
-  fetchFromGitHub,
-  idna,
-  netaddr,
-  py-cid,
-  py-multicodec,
-  trio,
-  pytestCheckHook,
-  setuptools,
-  psutil,
-  varint,
-  dnspython,
-  trio-typing,
-}:
-
-buildPythonPackage rec {
-  pname = "py-multiaddr";
-  version = "0.0.11";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "multiformats";
-    repo = "py-multiaddr";
-    tag = "v${version}";
-    hash = "sha256-mlHcuLVtczp3APXJFkWbjeY7xU39eFERa8hhiOEwBSU=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    varint
-    base58
-    netaddr
-    dnspython
-    trio-typing
-    trio
-    idna
-    py-cid
-    psutil
-    py-multicodec
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "multiaddr" ];
-
-  disabledTests = [
-    # Test is outdated
-    "test_resolve_cancellation_with_error"
-    # AssertionError
-    "test_ipv4_wildcard"
-  ];
-
-  disabledTestPaths = [
-    # Tests require network access
-    "tests/test_resolvers.py"
-  ];
-
-  meta = {
-    description = "Composable and future-proof network addresses";
-    homepage = "https://github.com/multiformats/py-multiaddr";
-    changelog = "https://github.com/multiformats/py-multiaddr/releases/tag/${src.tag}";
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
-    maintainers = with lib.maintainers; [ Luflosi ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2b2006b9bf78..914dc3073626 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -445,6 +445,7 @@ mapAliases {
   Pweave = throw "'Pweave' has been renamed to/replaced by 'pweave'"; # Converted to throw 2025-10-29
   py-deprecate = throw "'py-deprecate' has been renamed to/replaced by 'pydeprecate'"; # Converted to throw 2026-06-19
   py-eth-sig-utils = throw "py-eth-sig-utils has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
+  py-multiaddr = multiaddr; # added 2026-06-27
   py-scrypt = scrypt; # added 2025-08-07
   py_stringmatching = throw "'py_stringmatching' has been renamed to/replaced by 'py-stringmatching'"; # Converted to throw 2025-10-29
   pybind11-protobuf = throw "'pybind11-protobuf' was only used by or-tools, and with some overrides, so vendored in there until it's used in other places."; # Converted to throw 2025-11-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e382b9ef8ed..24f791c3e035 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10911,6 +10911,8 @@ self: super: with self; {
 
   multi-key-dict = callPackage ../development/python-modules/multi-key-dict { };
 
+  multiaddr = callPackage ../development/python-modules/multiaddr { };
+
   multidict = callPackage ../development/python-modules/multidict { };
 
   multimethod = callPackage ../development/python-modules/multimethod { };
@@ -13869,8 +13871,6 @@ self: super: with self; {
 
   py-moneyed = callPackage ../development/python-modules/py-moneyed { };
 
-  py-multiaddr = callPackage ../development/python-modules/py-multiaddr { };
-
   py-multibase = callPackage ../development/python-modules/py-multibase { };
 
   py-multicodec = callPackage ../development/python-modules/py-multicodec { };
