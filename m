From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coinmetrics-api-client: 2026.2.9.18 -> 2026.8.13.18
Date: Wed, 19 Aug 2026 22:16:51 +0000
Message-ID: <554494.patch.b4c2908a3b8c@nixpkgs.nixlore.dev>
In-Reply-To: <554494@nixpkgs.nixlore.dev>
References: <554494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554494/commits/b4c2908a3b8caf3af5bf7211414d02f930cda81a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coinmetrics-api-client/default.nix        | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/coinmetrics-api-client/default.nix b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
index 4e79fffb203e..da13f62982b2 100644
--- a/pkgs/development/python-modules/coinmetrics-api-client/default.nix
+++ b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
@@ -2,10 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  openapi-spec-validator,
   orjson,
   pandas,
   poetry-core,
   polars,
+  prance,
+  pyarrow,
   pytest-mock,
   pytestCheckHook,
   python-dateutil,
@@ -18,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "coinmetrics-api-client";
-  version = "2026.2.9.18";
+  version = "2026.8.13.18";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -26,20 +29,29 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "coinmetrics_api_client";
-    hash = "sha256-5R/Z/FItszcNAdwHkhzr/HWqQBbXsYf9Hub+HGdBEGo=";
+    hash = "sha256-pvT+teZY5G2zkpHU+tRxjv/HBYBrMnNeqVR4E1A4i9I=";
   };
 
-  pythonRelaxDeps = [ "typer" ];
+  pythonRelaxDeps = [
+    "typer"
+    "pandas"
+    "websocket-client"
+  ];
 
-  build-system = [ poetry-core ];
+  build-system = [
+    openapi-spec-validator
+    poetry-core
+    prance
+  ];
 
   dependencies = [
     orjson
+    pyarrow
     python-dateutil
     pyyaml
     requests
-    typer
     tqdm
+    typer
     websocket-client
   ];
 
