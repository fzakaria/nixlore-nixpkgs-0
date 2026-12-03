From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.pyicloud: 2026.10.1 -> 2026.11.2
Date: Thu, 03 Dec 2026 01:25:27 +0000
Message-ID: <596878.patch.eda49046ba32@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/eda49046ba32159a9eaedbc0b36cad59e6661fce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/timlaing/pyicloud/compare/2026.10.1...2026.11.2

Changelog: https://github.com/timlaing/pyicloud/releases/tag/2026.11.2
---
 .../python-modules/pyicloud/default.nix       | 34 +++++++++++++++----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyicloud/default.nix b/pkgs/development/python-modules/pyicloud/default.nix
index 9541c55e4e4d..3d6e8ad3072c 100644
--- a/pkgs/development/python-modules/pyicloud/default.nix
+++ b/pkgs/development/python-modules/pyicloud/default.nix
@@ -8,10 +8,11 @@
   fido2,
   keyring,
   keyrings-alt,
+  mcp,
   protobuf,
   pydantic,
+  pytest-asyncio,
   pytest-socket,
-  pytest-timeout,
   pytestCheckHook,
   pythonAtLeast,
   requests,
@@ -23,20 +24,26 @@
   typer,
   typing-extensions,
   tzlocal,
+  urllib3,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyicloud";
-  version = "2026.10.1";
+  version = "2026.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "timlaing";
     repo = "pyicloud";
     tag = finalAttrs.version;
-    hash = "sha256-Bzv7wSCeB8h+V1TJMFjT3r972PghR5MNupoqf2rWPG4=";
+    hash = "sha256-zAyitxluJcpumGPNhpnFoMpkJet+yfq+609WboKMKF4=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "--timeout=2"' ""
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
@@ -57,22 +64,37 @@ buildPythonPackage (finalAttrs: {
     tzlocal
   ];
 
-  pythonRelaxDeps = [ "tzlocal" ];
+  pythonRelaxDeps = [
+    "pydantic"
+    "tzlocal"
+  ];
 
   optional-dependencies = {
+    all = lib.concatAttrValues (lib.removeAttrs finalAttrs.passthru.optional-dependencies [ "all" ]);
     cli = [
       click
       rich
       typer
     ];
+    mcp = [
+      mcp
+      urllib3
+    ];
   };
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytest-socket
-    pytest-timeout
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+  ++ finalAttrs.passthru.optional-dependencies.all;
+
+  disabledTestPaths = [
+    # requires directory owned by root
+    #     pyicloud.services.mail.exceptions.UnsafeSyncStorage: Mail state requires trusted parent directories
+    "tests/test_mail_sync_cli.py"
+    "tests/test_mail_sync_storage.py"
+  ];
 
   pythonImportsCheck = [ "pyicloud" ];
 
