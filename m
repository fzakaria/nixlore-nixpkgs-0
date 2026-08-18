From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] python3Packages.pyipv8: 3.2.0 -> 3.2.1
Date: Tue, 18 Aug 2026 15:18:22 +0000
Message-ID: <553966.patch.e2dab5bfedf1@nixpkgs.nixlore.dev>
In-Reply-To: <553966@nixpkgs.nixlore.dev>
References: <553966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553966/commits/e2dab5bfedf16acade28d46cef91a91bdd65e879
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Tribler/py-ipv8/releases/tag/3.2.1
---
 .../python-modules/pyipv8/default.nix         | 40 +++++++++++--------
 1 file changed, 24 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pyipv8/default.nix b/pkgs/development/python-modules/pyipv8/default.nix
index 551867d1eb85..3f9f3405d570 100644
--- a/pkgs/development/python-modules/pyipv8/default.nix
+++ b/pkgs/development/python-modules/pyipv8/default.nix
@@ -1,59 +1,67 @@
 {
   lib,
-  fetchPypi,
-  aiohttp,
   aiohttp-apispec,
+  aiohttp,
   apispec,
   buildPythonPackage,
   cryptography,
   fetchFromGitHub,
+  fetchPypi,
+  ipv8-rust-tunnels,
   libnacl,
   marshmallow,
   packaging,
   pyasn1,
   pyopenssl,
-  setuptools,
   pytestCheckHook,
+  setuptools,
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyipv8";
-  version = "3.2";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tribler";
     repo = "py-ipv8";
-    tag = version;
-    hash = "sha256-lvkMWMwpKEbHcHZQ3rbG9MOS1/tufa/KphQT9iz5PcQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-TrtsdpXmqC4qcKLh/iwwsLEky3md8jBX78zrP6SEpaA=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    cryptography
-    libnacl
     aiohttp
     aiohttp-apispec
-    pyopenssl
-    pyasn1
+    apispec
+    cryptography
+    ipv8-rust-tunnels
+    libnacl
     marshmallow
-    typing-extensions
     packaging
-    apispec
+    pyasn1
+    pyopenssl
+    typing-extensions
   ];
 
-  doCheck = true;
-
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTestPaths = [
+    # No longer exposes the sockname attribute
+    "ipv8/test/REST/"
+  ];
+
+  pythonImportsCheck = [ "ipv8" ];
+
   meta = {
     description = "Python implementation of Tribler's IPv8 p2p-networking layer";
     homepage = "https://github.com/Tribler/py-ipv8";
+    changelog = "https://github.com/Tribler/py-ipv8/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ mkg20001 ];
   };
-}
+})
