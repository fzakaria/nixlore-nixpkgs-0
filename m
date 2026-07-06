From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.prometheus-fastapi-instrumentator: 7.1.0 -> 8.0.2
Date: Mon, 06 Jul 2026 07:33:59 +0000
Message-ID: <538898.patch.41321233001a@nixpkgs.nixlore.dev>
In-Reply-To: <538898@nixpkgs.nixlore.dev>
References: <538898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538898/commits/41321233001a011a1a2a8b1a6a8e59d5df731d66
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                                | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix b/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
index fb80a0fdd954..3d3adfe23108 100644
--- a/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
+++ b/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
@@ -14,14 +14,15 @@
   # tests
   devtools,
   fastapi,
-  httpx,
+  httpx2,
+  pytest-asyncio,
   pytestCheckHook,
   requests,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "prometheus-fastapi-instrumentator";
-  version = "7.1.0";
+  version = "8.0.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -29,7 +30,7 @@ buildPythonPackage (finalAttrs: {
     owner = "trallnag";
     repo = "prometheus-fastapi-instrumentator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-54h/kwIdzFzxdYglwcEBPkLYno1YH2iWklg35qY2b00=";
+    hash = "sha256-fTJjAM1jUZXfhjLo9xqlu45LaoqZ330ogOA6x7aByqw=";
   };
 
   build-system = [
@@ -44,7 +45,8 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     devtools
     fastapi
-    httpx
+    httpx2
+    pytest-asyncio
     pytestCheckHook
     requests
   ];
@@ -52,6 +54,14 @@ buildPythonPackage (finalAttrs: {
   # numerous test failures on Darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  # TODO: Cleanup when https://github.com/NixOS/nixpkgs/pull/538958 reaches
+  # `master`...
+  disabledTests = lib.optionals (lib.versionOlder fastapi.version "0.137") [
+    # Asserts that instrumentation works with fastapi 0.137+,
+    # fails on nixpkgs with fastapi 0.136.
+    "test_mount_inside_included_router_resolves_path"
+  ];
+
   pythonImportsCheck = [ "prometheus_fastapi_instrumentator" ];
 
   meta = {
