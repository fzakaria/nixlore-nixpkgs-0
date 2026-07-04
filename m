From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.pyicloud: 2.4.1 -> 2.6.5
Date: Sat, 04 Jul 2026 22:49:58 +0000
Message-ID: <538525.patch.469497c7cad0@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/469497c7cad018d50eaec4553a42b792fd1f9c7b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/timlaing/pyicloud/releases/tag/2.6.5
---
 .../python-modules/pyicloud/default.nix       | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyicloud/default.nix b/pkgs/development/python-modules/pyicloud/default.nix
index b5ab00d1a7aa..6b5464f6ee97 100644
--- a/pkgs/development/python-modules/pyicloud/default.nix
+++ b/pkgs/development/python-modules/pyicloud/default.nix
@@ -7,27 +7,32 @@
   fido2,
   keyring,
   keyrings-alt,
+  protobuf,
+  pydantic,
   pytest-mock,
   pytest-socket,
   pytestCheckHook,
   pythonAtLeast,
   requests,
+  rich,
   setuptools,
   setuptools-scm,
   srp,
+  tinyhtml,
+  typer,
   tzlocal,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyicloud";
-  version = "2.4.1";
+  version = "2.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "timlaing";
     repo = "pyicloud";
     tag = finalAttrs.version;
-    hash = "sha256-6Z5YhEqRzThQM5nHG0o+q4Rm/+A/ss3N6RDRz6mPJm4=";
+    hash = "sha256-wlBVQPGGt8Q6EeLceORfRn+MtRKtmum+z3WAG6ZR+2Q=";
   };
 
   build-system = [
@@ -41,16 +46,27 @@ buildPythonPackage (finalAttrs: {
     fido2
     keyring
     keyrings-alt
+    protobuf
+    pydantic
     requests
     srp
+    tinyhtml
     tzlocal
   ];
 
+  optional-dependencies = {
+    cli = [
+      rich
+      typer
+    ];
+  };
+
   nativeCheckInputs = [
     pytest-mock
     pytest-socket
     pytestCheckHook
-  ];
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "pyicloud" ];
 
