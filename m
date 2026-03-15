From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyworxcloud: 5.0.0 -> 6.0.5
Date: Sun, 15 Mar 2026 14:11:56 +0000
Message-ID: <500085.patch.0984e3184ad9@nixpkgs.nixlore.dev>
In-Reply-To: <500085@nixpkgs.nixlore.dev>
References: <500085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500085/commits/0984e3184ad9ceedea09fdd2b1289d361b46caf5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MTrab/pyworxcloud/releases/tag/v6.0.5
---
 pkgs/development/python-modules/pyworxcloud/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyworxcloud/default.nix b/pkgs/development/python-modules/pyworxcloud/default.nix
index 42b886c2f639..466c2684f2ae 100644
--- a/pkgs/development/python-modules/pyworxcloud/default.nix
+++ b/pkgs/development/python-modules/pyworxcloud/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aiohttp,
   awsiotsdk,
   buildPythonPackage,
   fetchFromGitHub,
@@ -7,18 +8,19 @@
   paho-mqtt,
   requests,
   urllib3,
+  tzdata,
 }:
 
 buildPythonPackage rec {
   pname = "pyworxcloud";
-  version = "5.0.0";
+  version = "6.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MTrab";
     repo = "pyworxcloud";
     tag = "v${version}";
-    hash = "sha256-eyMMtLgJuBIuPCyenYrHaRQIrb2tzPaIzM2UCAPPqDg=";
+    hash = "sha256-BqRdR202mF+aosAf1GRu8xcMSTkUrgxRVSgHyCg4wjA=";
   };
 
   pythonRelaxDeps = [ "awsiotsdk" ];
@@ -26,10 +28,12 @@ buildPythonPackage rec {
   build-system = [ poetry-core ];
 
   dependencies = [
+    aiohttp
     awsiotsdk
     paho-mqtt
     requests
     urllib3
+    tzdata
   ];
 
   pythonImportsCheck = [ "pyworxcloud" ];
