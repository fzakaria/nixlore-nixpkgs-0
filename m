From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.oschmod: fix tests with pytest 9.1
Date: Mon, 13 Jul 2026 09:36:51 +0000
Message-ID: <541370.patch.953bc491e540@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/953bc491e540c448bdafa83917be3e4f2c60bc7b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ERROR: Unknown config option: mock_use_standalone_module
---
 pkgs/development/python-modules/oschmod/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/oschmod/default.nix b/pkgs/development/python-modules/oschmod/default.nix
index 8ce9b703c6b2..e724623d1d90 100644
--- a/pkgs/development/python-modules/oschmod/default.nix
+++ b/pkgs/development/python-modules/oschmod/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  mock,
+  pytest-mock,
   pytestCheckHook,
 }:
 
@@ -18,7 +20,11 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    mock
+    pytest-mock
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "oschmod" ];
 
