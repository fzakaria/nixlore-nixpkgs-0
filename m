From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.txaio: 25.6.1 -> 25.12.2
Date: Mon, 19 Jan 2026 08:58:46 +0000
Message-ID: <481579.patch.38b950f3c00b@nixpkgs.nixlore.dev>
In-Reply-To: <481579@nixpkgs.nixlore.dev>
References: <481579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481579/commits/38b950f3c00bfcace0b5201510a988867c789b34
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/crossbario/txaio/blob/v25.12.2/docs/releases.rst
---
 .../python-modules/txaio/default.nix          | 44 ++++++-------------
 1 file changed, 14 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/txaio/default.nix b/pkgs/development/python-modules/txaio/default.nix
index 3289c9eaf663..0c33a85a3065 100644
--- a/pkgs/development/python-modules/txaio/default.nix
+++ b/pkgs/development/python-modules/txaio/default.nix
@@ -1,54 +1,38 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  mock,
-  pytest-asyncio,
+  fetchFromGitHub,
+  hatchling,
   pytestCheckHook,
-  twisted,
-  zope-interface,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "txaio";
-  version = "25.6.1";
-  format = "setuptools";
+  version = "25.12.2";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-2MA9yoI1Fcm8qSDfM1BJI65U8tq/R2zFqe1cwWke1oc=";
+  src = fetchFromGitHub {
+    owner = "crossbario";
+    repo = "txaio";
+    tag = "v${lib.replaceString "." "_" finalAttrs.version}";
+    hash = "sha256-/vlkjSOlQYbRpjMySBzoSBSXm0yxWSHmzIF3ZfFIR64=";
   };
 
-  propagatedBuildInputs = [
-    twisted
-    zope-interface
+  build-system = [
+    hatchling
   ];
 
   nativeCheckInputs = [
-    mock
-    pytest-asyncio
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # No real value
-    "test_sdist"
-    # Some tests seems out-dated and require additional data
-    "test_as_future"
-    "test_errback"
-    "test_create_future"
-    "test_callback"
-    "test_immediate_result"
-    "test_cancel"
-  ];
-
   pythonImportsCheck = [ "txaio" ];
 
   meta = {
     description = "Utilities to support code that runs unmodified on Twisted and asyncio";
     homepage = "https://github.com/crossbario/txaio";
-    changelog = "https://github.com/crossbario/txaio/blob/v${version}/docs/releases.rst";
+    changelog = "https://github.com/crossbario/txaio/blob/${finalAttrs.src.tag}/docs/releases.rst";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
