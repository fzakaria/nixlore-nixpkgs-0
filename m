From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.simplepush: 3.8.1 -> 3.8.1
Date: Wed, 07 Oct 2026 16:30:04 +0000
Message-ID: <571402.patch.f3c9dead3230@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/f3c9dead3230880671710daa5e70127fc7088e71
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/simplepush/simplepush-python/compare/v3.8.1...v3.8.1
---
 .../python-modules/simplepush/default.nix     | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/simplepush/default.nix b/pkgs/development/python-modules/simplepush/default.nix
index d645a79a9f4d..b96e20c68548 100644
--- a/pkgs/development/python-modules/simplepush/default.nix
+++ b/pkgs/development/python-modules/simplepush/default.nix
@@ -1,35 +1,41 @@
 {
   lib,
-  aiohttp,
   buildPythonPackage,
-  cryptography,
   fetchFromGitHub,
-  requests,
-  setuptools,
+  hatchling,
+  cryptography,
+  pynacl,
+  websockets,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "simplepush";
-  version = "2.2.5";
+  version = "3.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simplepush";
     repo = "simplepush-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/qjGJgoyI54rP+sD/Dqr1lFh8cFRboW91GYDCZgMIlM=";
+    hash = "sha256-J/kP0D70Ry+Wq081SH/Mn9RLTjBDQ0h/UBFa8k0PMIU=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
-    aiohttp
-    cryptography
-    requests
+    websockets
   ];
 
-  # Module has no tests
-  doCheck = false;
+  optional-dependencies = {
+    crypto = [ pynacl ];
+    legacy = [ cryptography ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "simplepush" ];
 
