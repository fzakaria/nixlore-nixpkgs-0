From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.pyrail: 0.4.1 -> 0.6.1
Date: Fri, 06 Nov 2026 01:24:31 +0000
Message-ID: <583840.patch.179e1d96bf8c@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/179e1d96bf8cb2dcc3f681622cd16ec077f5d42a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tjorim/pyrail/releases/tag/v0.6.1
---
 .../python-modules/pyrail/default.nix         | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyrail/default.nix b/pkgs/development/python-modules/pyrail/default.nix
index ce1f523c733d..360e8cd43004 100644
--- a/pkgs/development/python-modules/pyrail/default.nix
+++ b/pkgs/development/python-modules/pyrail/default.nix
@@ -1,10 +1,11 @@
 {
+  lib,
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  lib,
+  hatch-vcs,
+  hatchling,
   mashumaro,
-  poetry-core,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
@@ -12,19 +13,27 @@
 
 buildPythonPackage rec {
   pname = "pyrail";
-  version = "0.4.1";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tjorim";
     repo = "pyrail";
     tag = "v${version}";
-    hash = "sha256-MFsFtspL9cmhwu2oo8wx0Sjx2VpQe92JP9e0M7U8CL8=";
+    hash = "sha256-nQmlZn+F4JzZZf3xmdlwh5vDvhbnw9iTa5BGAJyl7t4=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
-  build-system = [ poetry-core ];
+  pythonRelaxDeps = [
+    "aiohttp"
+    "mashumaro"
+  ];
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
 
   dependencies = [
     aiohttp
