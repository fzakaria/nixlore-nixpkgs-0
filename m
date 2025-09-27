From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynacl: 1.5.0 -> 1.6.0; adopt
Date: Sat, 27 Sep 2025 02:20:34 +0000
Message-ID: <446510.patch.74ddb2ff68f8@nixpkgs.nixlore.dev>
In-Reply-To: <446510@nixpkgs.nixlore.dev>
References: <446510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446510/commits/74ddb2ff68f8a4b9bb9f22d5d1d5da6f5e0c2a0f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyca/pynacl/compare/1.5.0...1.6.0

Changelog: https://github.com/pyca/pynacl/blob/1.6.0/CHANGELOG.rst#160-2025-09-11

I had to switch the fetcher to GitHub because the pypi fetcher requires that
the url path be like
/${builtins.substring 0 1 pname}/${pname}/${pname}-${version}.${extension},
but the correct pypi URL for this version is this (case sensitive):
https://files.pythonhosted.org/packages/source/P/PyNaCl/pynacl-1.6.0.tar.gz.

Closes: #446500
---
 .../python-modules/pynacl/default.nix         | 52 ++++++++++---------
 1 file changed, 27 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
index 5f5b26a17acb..11a60e232336 100644
--- a/pkgs/development/python-modules/pynacl/default.nix
+++ b/pkgs/development/python-modules/pynacl/default.nix
@@ -1,62 +1,64 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  fetchpatch2,
-  pytestCheckHook,
-  sphinxHook,
-  pythonOlder,
-  libsodium,
   cffi,
+  fetchFromGitHub,
   hypothesis,
+  libsodium,
+  pytestCheckHook,
+  pytest-xdist,
+  pythonOlder,
+  setuptools,
+  sphinxHook,
 }:
 
 buildPythonPackage rec {
   pname = "pynacl";
-  version = "1.5.0";
+  version = "1.6.0";
   outputs = [
     "out"
     "doc"
   ];
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit version;
-    pname = "PyNaCl";
-    sha256 = "8ac7448f09ab85811607bdd21ec2464495ac8b7c66d146bf545b0f08fb9220ba";
+  src = fetchFromGitHub {
+    owner = "pyca";
+    repo = "pynacl";
+    tag = version;
+    hash = "sha256-7SDJB2bXn0IGJQi597yehs9epdfmS7slbQ97vFVUkEA=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # sphinx 8 compat
-      url = "https://github.com/pyca/pynacl/commit/81943b3c61b9cc731ae0f2e87b7a91e42fbc8fa1.patch";
-      hash = "sha256-iO3pBqGW2zZE8lG8khpPjqJso9/rmFbdnwCcBs8iFeI=";
-    })
+  build-system = [
+    cffi
+    setuptools
   ];
 
+  # cffi is listed in both build-system.requires and project.dependencies,
+  # and is indeed needed in both when cross-compiling
+  dependencies = [ cffi ];
+
   nativeBuildInputs = [ sphinxHook ];
 
   buildInputs = [ libsodium ];
 
   propagatedNativeBuildInputs = [ cffi ];
 
-  propagatedBuildInputs = [ cffi ];
-
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
+    pytest-xdist
   ];
 
-  SODIUM_INSTALL = "system";
+  env.SODIUM_INSTALL = "system";
 
   pythonImportsCheck = [ "nacl" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python binding to the Networking and Cryptography (NaCl) library";
     homepage = "https://github.com/pyca/pynacl/";
-    license = licenses.asl20;
-    maintainers = [ ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
   };
 }
