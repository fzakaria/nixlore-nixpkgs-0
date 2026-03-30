From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/76] python3Packages.satel-integra: 0.3.7 -> 1.0.0
Date: Mon, 30 Mar 2026 05:26:51 +0000
Message-ID: <504899.patch.8ecedeb72401@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/8ecedeb724013ea5cbe19d8da02678b4c2780f13
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/c-soft/satel_integra/compare/0.3.7...1.0.0

Changelog: https://github.com/c-soft/satel_integra/releases/tag/1.0.0
---
 .../python-modules/satel-integra/default.nix  | 29 ++++++++++++-------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/satel-integra/default.nix b/pkgs/development/python-modules/satel-integra/default.nix
index e6d7d4650fd0..0db8234d8d8b 100644
--- a/pkgs/development/python-modules/satel-integra/default.nix
+++ b/pkgs/development/python-modules/satel-integra/default.nix
@@ -3,32 +3,39 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  click,
+  setuptools-scm,
+  cryptography,
+  pytest-asyncio,
+  pytest-cov-stub,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "satel-integra";
-  version = "0.3.7";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "c-soft";
     repo = "satel_integra";
     tag = version;
-    hash = "sha256-nCFb8NaZQ6TO4aXCSpbbHGkJr3nJVkt1R4hi9mts070=";
+    hash = "sha256-KMbNa/XSyLF1rAB5qm/Sw2GLgigNGaj8g94Np9FSvhY=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "'pytest-runner'," ""
-  '';
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  build-system = [ setuptools ];
+  dependencies = [
+    cryptography
+  ];
 
-  dependencies = [ click ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "satel_integra" ];
 
