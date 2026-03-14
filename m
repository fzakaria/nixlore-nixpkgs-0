From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kserve: 0.16.0 -> 0.17.0
Date: Sat, 14 Mar 2026 11:23:23 +0000
Message-ID: <499798.patch.2b76e5d3b265@nixpkgs.nixlore.dev>
In-Reply-To: <499798@nixpkgs.nixlore.dev>
References: <499798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499798/commits/2b76e5d3b2656d68c02cf199c9da937030e822a0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kserve/kserve/compare/v0.16.0...v0.17.0

Changelog: https://github.com/kserve/kserve/releases/tag/v0.17.0
---
 .../python-modules/kserve/default.nix         | 33 ++++++++++---------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/kserve/default.nix b/pkgs/development/python-modules/kserve/default.nix
index 04cde3216496..f091c1301ba2 100644
--- a/pkgs/development/python-modules/kserve/default.nix
+++ b/pkgs/development/python-modules/kserve/default.nix
@@ -3,17 +3,19 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
 
   # build-system
   setuptools,
 
   # dependencies
+  aiohttp,
   cloudevents,
+  cryptography,
   fastapi,
   grpc-interceptor,
   grpcio,
   grpcio-tools,
+  h11,
   httpx,
   kubernetes,
   numpy,
@@ -24,10 +26,13 @@
   psutil,
   pydantic,
   python-dateutil,
+  python-multipart,
   pyyaml,
   six,
+  starlette,
   tabulate,
   timing-asgi,
+  urllib3,
   uvicorn,
 
   # optional-dependencies
@@ -54,37 +59,29 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kserve";
-  version = "0.16.0";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kserve";
     repo = "kserve";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f6ILZMLxfckEpy7wSgCqUx89JWSnn0DbQiqRSHcQHms=";
+    hash = "sha256-gLYYuIy43cuXrCvjjXLHMim0m/EAwaivLdFhKuUdeX0=";
   };
 
-  patches = [
-    # Fix vllm imports in python/kserve/kserve/protocol/rest/openai/types/__init__.py
-    # Submitted upstream: https://github.com/kserve/kserve/pull/4882
-    (fetchpatch2 {
-      name = "update-vllm-imports-to-fix-compat";
-      url = "https://github.com/kserve/kserve/commit/dd1575501e56f588103f448efca684bc54569b81.patch";
-      stripLen = 2;
-      hash = "sha256-K0ImsDADhH6G3R+27nRX/sD7UdRXptYIkLaoxuwB8+M=";
-    })
-  ];
-
   sourceRoot = "${finalAttrs.src.name}/python/kserve";
 
   pythonRelaxDeps = [
+    "cryptography"
     "fastapi"
     "httpx"
     "numpy"
     "prometheus-client"
     "protobuf"
-    "uvicorn"
     "psutil"
+    "python-multipart"
+    "starlette"
+    "uvicorn"
   ];
 
   build-system = [
@@ -92,11 +89,14 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    aiohttp
     cloudevents
+    cryptography
     fastapi
     grpc-interceptor
     grpcio
     grpcio-tools
+    h11
     httpx
     kubernetes
     numpy
@@ -107,10 +107,13 @@ buildPythonPackage (finalAttrs: {
     psutil
     pydantic
     python-dateutil
+    python-multipart
     pyyaml
     six
+    starlette
     tabulate
     timing-asgi
+    urllib3
     uvicorn
   ]
   ++ uvicorn.optional-dependencies.standard;
