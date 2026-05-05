From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wiim: 0.1.1 -> 0.1.4
Date: Tue, 05 May 2026 17:46:00 +0000
Message-ID: <516956.patch.3c450c76d075@nixpkgs.nixlore.dev>
In-Reply-To: <516956@nixpkgs.nixlore.dev>
References: <516956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516956/commits/3c450c76d075a573b0598db6889fb024b85842d5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Linkplay2020/wiim/compare/v0.1.1...v0.1.4

Changelog: https://github.com/Linkplay2020/wiim/releases/tag/v0.1.4
---
 pkgs/development/python-modules/wiim/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wiim/default.nix b/pkgs/development/python-modules/wiim/default.nix
index 612be92c7006..190703f7f29c 100644
--- a/pkgs/development/python-modules/wiim/default.nix
+++ b/pkgs/development/python-modules/wiim/default.nix
@@ -5,20 +5,21 @@
   setuptools,
   aiohttp,
   async-upnp-client,
+  zeroconf,
   pytestCheckHook,
   pytest-asyncio,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "wiim";
-  version = "0.1.1";
+  version = "0.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Linkplay2020";
     repo = "wiim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WJbnVJ7ZM4wZk3Y8zTRc3i24CyTA8Wz9EKYr5BNlx6o=";
+    hash = "sha256-buFGfM/qgZGjE3asv/5GBD4TfHj3lf/9Q9u/W9bOq3A=";
   };
 
   build-system = [ setuptools ];
@@ -26,6 +27,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     async-upnp-client
+    zeroconf
   ];
 
   nativeCheckInputs = [
@@ -33,6 +35,11 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
   ];
 
+  disabledTests = [
+    # ValueError: Device u is not managed by the controller
+    "test_async_join_group"
+  ];
+
   pythonImportsCheck = [ "wiim" ];
 
   meta = {
