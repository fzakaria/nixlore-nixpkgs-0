From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-socks: 3.0.0 -> 3.1.1
Date: Sat, 17 Oct 2026 02:53:02 +0000
Message-ID: <575098.patch.7bb4b97d4163@nixpkgs.nixlore.dev>
In-Reply-To: <575098@nixpkgs.nixlore.dev>
References: <575098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575098/commits/7bb4b97d4163a7da2d77ebd18ed124e9e3a90d62
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/romis2012/python-socks/compare/v3.0.0...v3.1.1

Changelog: https://github.com/romis2012/python-socks/releases/tag/v3.1.1
---
 .../python-modules/python-socks/default.nix       | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/python-socks/default.nix b/pkgs/development/python-modules/python-socks/default.nix
index e8add4244595..fc74b64ba091 100644
--- a/pkgs/development/python-modules/python-socks/default.nix
+++ b/pkgs/development/python-modules/python-socks/default.nix
@@ -3,9 +3,7 @@
   anyio,
   async-timeout,
   buildPythonPackage,
-  curio,
   fetchFromGitHub,
-  flask,
   pytest-asyncio,
   pytest-trio,
   pytestCheckHook,
@@ -20,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-socks";
-  version = "3.0.0";
+  version = "3.1.1";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -29,26 +27,19 @@ buildPythonPackage (finalAttrs: {
     owner = "romis2012";
     repo = "python-socks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Pp5059O2k4Bd/+s5ZrOUR6d/+t5T5xeMTqTQ2f4N3RM=";
+    hash = "sha256-4+3z/n8DTVRK0/f/MNy8gvnRwA69WwPvLSCFEN/dOvk=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    trio
-    curio
-    async-timeout
-  ];
-
   optional-dependencies = {
+    asyncio = [ ];
     trio = [ trio ];
-    curio = [ curio ];
     anyio = [ anyio ];
   };
 
   nativeCheckInputs = [
     anyio
-    flask
     pytest-asyncio
     pytest-trio
     pytestCheckHook
