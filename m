From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.osprofiler: 4.3.0 -> 4.4.0
Date: Tue, 05 May 2026 20:27:23 +0000
Message-ID: <517019.patch.3830532deb9d@nixpkgs.nixlore.dev>
In-Reply-To: <517019@nixpkgs.nixlore.dev>
References: <517019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517019/commits/3830532deb9de5fd1d6a4893613f60ca6718ba49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osprofiler/default.nix     | 27 ++++++++++++++-----
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/osprofiler/default.nix b/pkgs/development/python-modules/osprofiler/default.nix
index f4eb83ef4c3c..8e480eabcc73 100644
--- a/pkgs/development/python-modules/osprofiler/default.nix
+++ b/pkgs/development/python-modules/osprofiler/default.nix
@@ -1,26 +1,34 @@
 {
   lib,
   buildPythonPackage,
+  ddt,
+  docutils,
+  elasticsearch,
   fetchPypi,
   netaddr,
+  opentelemetry-exporter-otlp,
+  opentelemetry-sdk,
   oslo-concurrency,
   oslo-config,
   oslo-serialization,
   oslo-utils,
   prettytable,
+  pymongo,
+  redis,
   requests,
   setuptools,
+  stestrCheckHook,
   webob,
 }:
 
 buildPythonPackage rec {
   pname = "osprofiler";
-  version = "4.3.0";
+  version = "4.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-d6jaKyO7X5BIBUvVzMRdCshFdMqKiO8SC4+sbohk4kw=";
+    hash = "sha256-bgjffu9q/A0tAngT1A5DyyKPDrPrNEHWFJXCgA6/oyA=";
   };
 
   build-system = [ setuptools ];
@@ -36,11 +44,16 @@ buildPythonPackage rec {
     webob
   ];
 
-  # NOTE(vinetos): OSProfiler depends on jeager-client which use opentracing
-  # Opentracing and jeager-client are archived since 2022.
-  # As this package is made only to support old OpenStack clients and bindings,
-  # We do not really care
-  doCheck = false;
+  nativeCheckInputs = [
+    ddt
+    docutils
+    elasticsearch
+    opentelemetry-exporter-otlp
+    opentelemetry-sdk
+    pymongo
+    redis
+    stestrCheckHook
+  ];
 
   pythonImportsCheck = [ "osprofiler" ];
 
