From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.roombapy: 1.9.1 -> 2.0.2
Date: Fri, 06 Nov 2026 01:24:35 +0000
Message-ID: <583840.patch.c220ec809e9b@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/c220ec809e9b0ff677750f74eb5c1344c5511bd6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pschmitt/roombapy/releases/tag/2.0.2
---
 .../python-modules/roombapy/default.nix       | 25 +++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/roombapy/default.nix b/pkgs/development/python-modules/roombapy/default.nix
index 5f3117a1d155..627a247215e0 100644
--- a/pkgs/development/python-modules/roombapy/default.nix
+++ b/pkgs/development/python-modules/roombapy/default.nix
@@ -1,39 +1,49 @@
 {
   lib,
+  aiomqtt,
   buildPythonPackage,
   click,
   fetchFromGitHub,
   mashumaro,
   orjson,
-  paho-mqtt,
   poetry-core,
   pytest-asyncio,
   pytestCheckHook,
   tabulate,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "roombapy";
-  version = "1.9.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pschmitt";
     repo = "roombapy";
     tag = version;
-    hash = "sha256-63PqNmJC0IWPPMVyZdKoZikvBA4phMcYxlTBk/m1cq0=";
+    hash = "sha256-7E68w7BDmERCCQjdB79vw60Xy/nAQKH2ym8qzPOAU2I=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.12.5,<0.13.0" "uv_build"
+  '';
+
   nativeBuildInputs = [
     poetry-core
   ];
 
   pythonRelaxDeps = [ "orjson" ];
 
-  propagatedBuildInputs = [
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    aiomqtt
     mashumaro
     orjson
-    paho-mqtt
   ];
 
   optional-dependencies.cli = [
@@ -48,7 +58,12 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     # Requires network access
+    "tests/test_client.py"
+    "tests/test_commands.py"
     "tests/test_discovery.py"
+    "tests/test_robustness.py"
+    "tests/test_supervisor.py"
+    "tests/test_watch.py"
   ];
 
   disabledTests = [
