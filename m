From: "Rohit Singh" <Rohit1.Singh@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.{kazoo,pure-sasl}: add optional dependencies
Date: Fri, 13 Feb 2026 10:07:40 +0000
Message-ID: <490063.patch.9f182eb031e6@nixpkgs.nixlore.dev>
In-Reply-To: <490063@nixpkgs.nixlore.dev>
References: <490063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490063/commits/9f182eb031e6b6c7ca06bede2c6bf56be0e90054
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kazoo/default.nix          | 16 ++++++++++
 .../python-modules/pure-sasl/default.nix      | 32 +++++++++++++------
 2 files changed, 39 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/kazoo/default.nix b/pkgs/development/python-modules/kazoo/default.nix
index 06ddce72862c..2c3f84bc2bc7 100644
--- a/pkgs/development/python-modules/kazoo/default.nix
+++ b/pkgs/development/python-modules/kazoo/default.nix
@@ -2,6 +2,11 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+
+  # optional dependencies
+  eventlet,
+  gevent,
+  pure-sasl,
 }:
 
 buildPythonPackage rec {
@@ -14,6 +19,17 @@ buildPythonPackage rec {
     hash = "sha256-kFeWrk9MEr1OSukubl0BhDnmtWyM+7JIJTYuebIw2rE=";
   };
 
+  optional-dependencies = {
+    eventlet = [ eventlet ];
+    gevent = [ gevent ];
+    sasl = [ pure-sasl ];
+  };
+
+  pythonImportsCheck = [
+    "kazoo"
+    "kazoo.client"
+  ];
+
   # tests take a long time to run and leave threads hanging
   doCheck = false;
 
diff --git a/pkgs/development/python-modules/pure-sasl/default.nix b/pkgs/development/python-modules/pure-sasl/default.nix
index 6e76ecb7dd61..e7f339d0e9aa 100644
--- a/pkgs/development/python-modules/pure-sasl/default.nix
+++ b/pkgs/development/python-modules/pure-sasl/default.nix
@@ -2,7 +2,15 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build system
+  setuptools,
+
+  # optional dependencies
   pykerberos,
+
+  # test dependencies
+  mock,
   pytestCheckHook,
   six,
 }:
@@ -10,7 +18,7 @@
 buildPythonPackage rec {
   pname = "pure-sasl";
   version = "0.6.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thobbs";
@@ -19,23 +27,29 @@ buildPythonPackage rec {
     hash = "sha256-AHoZ3QZLr0JLE8+a2zkB06v2wRknxhgm/tcEPXaJX/U=";
   };
 
-  postPatch = ''
-    substituteInPlace tests/unit/test_mechanism.py \
-      --replace 'from mock import patch' 'from unittest.mock import patch'
-  '';
+  build-system = [ setuptools ];
 
-  pythonImportsCheck = [ "puresasl" ];
+  optional-dependencies = {
+    gssapi = [ pykerberos ];
+  };
+
+  pythonImportsCheck = [
+    "puresasl"
+    "puresasl.client"
+    "puresasl.mechanisms"
+  ];
 
   nativeCheckInputs = [
-    pykerberos
+    mock
     pytestCheckHook
     six
-  ];
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
 
   meta = {
     description = "Reasonably high-level SASL client written in pure Python";
     homepage = "http://github.com/thobbs/pure-sasl";
-    changelog = "https://github.com/thobbs/pure-sasl/blob/0.6.2/CHANGES.rst";
+    changelog = "https://github.com/thobbs/pure-sasl/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jherland ];
   };
