From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysrdaligateway: 0.16.2 -> 0.17.0
Date: Mon, 24 Nov 2025 19:15:16 +0000
Message-ID: <464659.patch.082060494352@nixpkgs.nixlore.dev>
In-Reply-To: <464659@nixpkgs.nixlore.dev>
References: <464659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464659/commits/08206049435268c1fc3ea5dcec0567c0c6dabe40
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed all unit tests:
https://github.com/maginawin/PySrDaliGateway/commit/a9abbb08aba94adbf89cdf464945c5329d0efbf3

Diff: https://github.com/maginawin/PySrDaliGateway/compare/v0.16.2...v0.17.0

Changelog: https://github.com/maginawin/PySrDaliGateway/releases/tag/v0.17.0
---
 .../python-modules/pysrdaligateway/default.nix      | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pysrdaligateway/default.nix b/pkgs/development/python-modules/pysrdaligateway/default.nix
index 8e13264c1218..7e865144f0d1 100644
--- a/pkgs/development/python-modules/pysrdaligateway/default.nix
+++ b/pkgs/development/python-modules/pysrdaligateway/default.nix
@@ -3,25 +3,21 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  wheel,
   cryptography,
   paho-mqtt,
   psutil,
-  pytestCheckHook,
-  pytest-asyncio,
-  pytest-cov,
 }:
 
 buildPythonPackage rec {
   pname = "pysrdaligateway";
-  version = "0.16.2";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "maginawin";
     repo = "PySrDaliGateway";
     tag = "v${version}";
-    hash = "sha256-V6yc2SGgF6ab9UOSwxGbUh43A/9x7SCTPQDbakoTbd0=";
+    hash = "sha256-Nh8K/Eyc4wyQt1Di1q5XpAcOEnTy7Oz+8siCebnMvkM=";
   };
 
   build-system = [ setuptools ];
@@ -34,9 +30,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "PySrDaliGateway" ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  # upstream "relies on manual integration testing with physical DALI hardware"
+  doCheck = false;
 
   meta = {
     changelog = "https://github.com/maginawin/PySrDaliGateway/releases/tag/${src.tag}";
