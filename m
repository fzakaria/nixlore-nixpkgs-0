From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.greeclimate: 3.2.0 -> 3.5.2
Date: Fri, 06 Nov 2026 01:24:36 +0000
Message-ID: <583840.patch.0e056f91da01@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/0e056f91da014d3b3b8d6171cc1ff9f25eafacc8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cmroche/greeclimate/blob/refs/tags/v3.5.2/CHANGELOG.md
---
 .../python-modules/greeclimate/default.nix         | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/greeclimate/default.nix b/pkgs/development/python-modules/greeclimate/default.nix
index d1843a11a767..7b39b778ff80 100644
--- a/pkgs/development/python-modules/greeclimate/default.nix
+++ b/pkgs/development/python-modules/greeclimate/default.nix
@@ -2,33 +2,37 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
-  netifaces,
+  gitMinimal,
+  ifaddr,
   pycryptodome,
   pytest-asyncio,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "greeclimate";
-  version = "3.2.0";
+  version = "3.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cmroche";
     repo = "greeclimate";
     tag = "v${version}";
-    hash = "sha256-lDsMx08BDaUZwmT9afwj9SOMovOftNOlfNV5btSAW8E=";
+    hash = "sha256-qtdMEN4zMAA28/Co+T9HDu7OuRjTMdTRXJnWPiwuTSY=";
   };
 
+  pythonRelaxDeps = [ "pycryptodome" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
-    netifaces
+    ifaddr
     pycryptodome
   ];
 
   nativeCheckInputs = [
+    gitMinimal
     pytest-asyncio
     pytestCheckHook
   ];
