From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python3Packages.pyhik: 0.4.8 -> 0.5.0
Date: Thu, 03 Dec 2026 01:25:26 +0000
Message-ID: <596878.patch.82e05a936542@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/82e05a93654239cff1a049b650c4b7ba315e3953
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mezz64/pyHik/compare/0.4.8...0.5.0
---
 pkgs/development/python-modules/pyhik/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhik/default.nix b/pkgs/development/python-modules/pyhik/default.nix
index d6086b9ceb80..d283c963e55c 100644
--- a/pkgs/development/python-modules/pyhik/default.nix
+++ b/pkgs/development/python-modules/pyhik/default.nix
@@ -5,18 +5,19 @@
   pytestCheckHook,
   requests,
   setuptools,
+  xmltodict,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyhik";
-  version = "0.4.8";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mezz64";
     repo = "pyHik";
     tag = finalAttrs.version;
-    hash = "sha256-QsWjue4rv0DMgeWQr13fxDbpBLLQrWf7xRqPaCEYDYc=";
+    hash = "sha256-TYBrP2CoXb41AaIhhRBA0fZvim9CWkv5ZyldSS7GH+s=";
   };
 
   build-system = [
@@ -25,6 +26,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     requests
+    xmltodict
   ];
 
   # Tests are disabled due to fragile XML namespace assertions
