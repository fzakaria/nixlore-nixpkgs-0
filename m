From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/37] python3Packages.arcam-fmj: 3.0.0 -> 3.0.1.post1
Date: Fri, 16 Oct 2026 21:01:50 +0000
Message-ID: <574983.patch.832a66ee9ea8@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/832a66ee9ea8fcb2a3875a60cae0adaca8a9b259
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elupus/arcam_fmj/compare/3.0.0...3.0.1.post1

Changelog: https://github.com/elupus/arcam_fmj/releases/tag/3.0.1.post1
---
 .../python-modules/arcam-fmj/default.nix      | 29 +++++++------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/arcam-fmj/default.nix b/pkgs/development/python-modules/arcam-fmj/default.nix
index f76f57f12fe7..024ca0a5fa4a 100644
--- a/pkgs/development/python-modules/arcam-fmj/default.nix
+++ b/pkgs/development/python-modules/arcam-fmj/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   pythonAtLeast,
   fetchFromGitHub,
-  setuptools,
+  hatchling,
+  uv-dynamic-versioning,
   aiohttp,
   attrs,
   defusedxml,
   serialx,
-  pytest-asyncio_0,
+  pytest-asyncio,
   pytest-aiohttp,
   pytest-mock,
   pytestCheckHook,
@@ -16,17 +17,20 @@
 
 buildPythonPackage rec {
   pname = "arcam-fmj";
-  version = "3.0.0";
+  version = "3.0.1.post1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "arcam_fmj";
     tag = version;
-    hash = "sha256-LHNJSvXcc14SJtPckqnZRaRl06po8vZoaIuP+W/jT5k=";
+    hash = "sha256-hq1+RRF7ZQndsFNw+A6gLpLS2OCuMmjnCoYopSk6XiM=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
 
   dependencies = [
     aiohttp
@@ -36,25 +40,12 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytest-asyncio_0
+    pytest-asyncio
     pytest-aiohttp
     pytest-mock
     pytestCheckHook
   ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.12") [
-    # stuck on EpollSelector.poll()
-    "test_power"
-    "test_multiple"
-    "test_invalid_command"
-    "test_state"
-    "test_silent_server_request"
-    "test_silent_server_disconnect"
-    "test_heartbeat"
-    "test_cancellation"
-    "test_unsupported_zone"
-  ];
-
   pythonImportsCheck = [
     "arcam.fmj"
     "arcam.fmj.client"
