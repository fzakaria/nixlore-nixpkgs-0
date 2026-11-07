From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] treewide: use pytest-benchmark-stub when benchmarks are disabled
Date: Sat, 07 Nov 2026 03:07:22 +0000
Message-ID: <584255.patch.64edad4d0b5e@nixpkgs.nixlore.dev>
In-Reply-To: <584255@nixpkgs.nixlore.dev>
References: <584255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584255/commits/64edad4d0b5e0c9b90db3d7956d57f5b2d9586fd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exabgp/package.nix                            | 2 +-
 pkgs/by-name/gd/gdal/package.nix                              | 2 +-
 pkgs/development/python-modules/ahocorasick-rs/default.nix    | 4 ++--
 pkgs/development/python-modules/atopile/default.nix           | 4 ++--
 pkgs/development/python-modules/automat/default.nix           | 4 ++--
 pkgs/development/python-modules/bitstring/default.nix         | 4 ++--
 pkgs/development/python-modules/boost-histogram/default.nix   | 4 ++--
 pkgs/development/python-modules/bytewax/default.nix           | 4 ++--
 pkgs/development/python-modules/cuda-tile/default.nix         | 4 ++--
 pkgs/development/python-modules/dramatiq/default.nix          | 4 ++--
 pkgs/development/python-modules/fastcrc/default.nix           | 4 ++--
 pkgs/development/python-modules/flask-restx/default.nix       | 4 ++--
 pkgs/development/python-modules/geoalchemy2/default.nix       | 4 ++--
 pkgs/development/python-modules/getmac/default.nix            | 4 ++--
 pkgs/development/python-modules/gilknocker/default.nix        | 4 ++--
 pkgs/development/python-modules/graphene/default.nix          | 4 ++--
 pkgs/development/python-modules/guessit/default.nix           | 4 ++--
 pkgs/development/python-modules/ibis-framework/default.nix    | 4 ++--
 pkgs/development/python-modules/ical/default.nix              | 4 ++--
 pkgs/development/python-modules/janus/default.nix             | 4 ++--
 pkgs/development/python-modules/labgrid/default.nix           | 4 ++--
 pkgs/development/python-modules/libipld/default.nix           | 4 ++--
 pkgs/development/python-modules/limits/default.nix            | 4 ++--
 pkgs/development/python-modules/matrix-nio/default.nix        | 4 ++--
 pkgs/development/python-modules/motmetrics/default.nix        | 4 ++--
 pkgs/development/python-modules/numbagg/default.nix           | 4 ++--
 .../opentelemetry-instrumentation-logging/default.nix         | 4 ++--
 .../opentelemetry-instrumentation-requests/default.nix        | 4 ++--
 .../opentelemetry-propagator-aws-xray/default.nix             | 4 ++--
 pkgs/development/python-modules/polars/default.nix            | 4 ++--
 pkgs/development/python-modules/prometheus-client/default.nix | 4 ++--
 pkgs/development/python-modules/pure-protobuf/default.nix     | 4 ++--
 pkgs/development/python-modules/py3dtiles/default.nix         | 4 ++--
 pkgs/development/python-modules/py7zr/default.nix             | 4 ++--
 pkgs/development/python-modules/pykakasi/default.nix          | 4 ++--
 pkgs/development/python-modules/pyppmd/default.nix            | 4 ++--
 pkgs/development/python-modules/pystac-client/default.nix     | 4 ++--
 pkgs/development/python-modules/pytensor/default.nix          | 4 ++--
 pkgs/development/python-modules/python-olm/default.nix        | 4 ++--
 .../python-modules/python-statemachine/default.nix            | 4 ++--
 pkgs/development/python-modules/rtoml/default.nix             | 4 ++--
 pkgs/development/python-modules/simple-parsing/default.nix    | 4 ++--
 pkgs/development/python-modules/sqlitedict/default.nix        | 4 ++--
 pkgs/development/python-modules/uiprotect/default.nix         | 4 ++--
 pkgs/development/python-modules/ulid-transform/default.nix    | 4 ++--
 pkgs/development/python-modules/wn/default.nix                | 4 ++--
 46 files changed, 90 insertions(+), 90 deletions(-)

diff --git a/pkgs/by-name/ex/exabgp/package.nix b/pkgs/by-name/ex/exabgp/package.nix
index e89e1bfea0e4..28e7b87169d6 100644
--- a/pkgs/by-name/ex/exabgp/package.nix
+++ b/pkgs/by-name/ex/exabgp/package.nix
@@ -37,7 +37,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hypothesis
     psutil
     pytest-asyncio
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-timeout
     pytest-xdist
     pytestCheckHook
diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
index 9fb0081b3197..cba30afc07ed 100644
--- a/pkgs/by-name/gd/gdal/package.nix
+++ b/pkgs/by-name/gd/gdal/package.nix
@@ -257,7 +257,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
   nativeInstallCheckInputs = with python3Packages; [
     pytestCheckHook
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-env
     filelock
     lxml
diff --git a/pkgs/development/python-modules/ahocorasick-rs/default.nix b/pkgs/development/python-modules/ahocorasick-rs/default.nix
index 460acc07ada0..def56f644b97 100644
--- a/pkgs/development/python-modules/ahocorasick-rs/default.nix
+++ b/pkgs/development/python-modules/ahocorasick-rs/default.nix
@@ -8,7 +8,7 @@
   pyahocorasick,
   hypothesis,
   typing-extensions,
-  pytest-benchmark,
+  pytest-benchmark-stub,
 }:
 
 buildPythonPackage rec {
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   dependencies = lib.optionals (pythonOlder "3.12") [ typing-extensions ];
 
   nativeCheckInputs = [
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
     pyahocorasick
     hypothesis
diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index cbac1fd6c0f7..13707cd9e699 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -53,7 +53,7 @@
   # tests
   pytestCheckHook,
 
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-timeout,
   pytest-datafiles,
   pytest-xdist,
@@ -141,7 +141,7 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
     pytestCheckHook
     pytest-xdist
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-datafiles
     pytest-timeout
     hypothesis
diff --git a/pkgs/development/python-modules/automat/default.nix b/pkgs/development/python-modules/automat/default.nix
index a07ebaf1ca67..683fb8b9d32d 100644
--- a/pkgs/development/python-modules/automat/default.nix
+++ b/pkgs/development/python-modules/automat/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   hatch-vcs,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytestCheckHook,
   setuptools,
 }:
@@ -25,7 +25,7 @@ let
     ];
 
     nativeCheckInputs = [
-      pytest-benchmark
+      pytest-benchmark-stub
       pytestCheckHook
     ];
 
diff --git a/pkgs/development/python-modules/bitstring/default.nix b/pkgs/development/python-modules/bitstring/default.nix
index 71b04ee82b67..e939ddf9b547 100644
--- a/pkgs/development/python-modules/bitstring/default.nix
+++ b/pkgs/development/python-modules/bitstring/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   bitarray,
   setuptools,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytestCheckHook,
 }:
 
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   dependencies = [ bitarray ];
 
   nativeCheckInputs = [
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
   ];
 
diff --git a/pkgs/development/python-modules/boost-histogram/default.nix b/pkgs/development/python-modules/boost-histogram/default.nix
index 2b04a751713f..73a3b9bbd6c1 100644
--- a/pkgs/development/python-modules/boost-histogram/default.nix
+++ b/pkgs/development/python-modules/boost-histogram/default.nix
@@ -22,7 +22,7 @@
 
   # tests
   pytestCheckHook,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-xdist,
   cloudpickle,
   hypothesis,
@@ -60,7 +60,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-xdist
     cloudpickle
     hypothesis
diff --git a/pkgs/development/python-modules/bytewax/default.nix b/pkgs/development/python-modules/bytewax/default.nix
index d4b48bf479ab..8dcad68b3e3f 100644
--- a/pkgs/development/python-modules/bytewax/default.nix
+++ b/pkgs/development/python-modules/bytewax/default.nix
@@ -24,7 +24,7 @@
   # test
   myst-parser,
   pytestCheckHook,
-  pytest-benchmark,
+  pytest-benchmark-stub,
 }:
 
 buildPythonPackage rec {
@@ -82,7 +82,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     myst-parser
     pytestCheckHook
-    pytest-benchmark
+    pytest-benchmark-stub
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index c63021b61bcf..184cbf9aece1 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -23,7 +23,7 @@
   llvm,
   numba-cuda,
   numpy,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-env,
   pytestCheckHook,
   torch,
@@ -140,7 +140,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     llvm # FileCheck, for the MLIR tests
     numba-cuda
     numpy
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-env
     pytestCheckHook
     torch
diff --git a/pkgs/development/python-modules/dramatiq/default.nix b/pkgs/development/python-modules/dramatiq/default.nix
index 09e96788e422..c9f83f2bdc38 100644
--- a/pkgs/development/python-modules/dramatiq/default.nix
+++ b/pkgs/development/python-modules/dramatiq/default.nix
@@ -8,7 +8,7 @@
   prometheus-client,
   pylibmc,
   pytestCheckHook,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-cov-stub,
   redis,
   setuptools_80,
@@ -54,7 +54,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
-    pytest-benchmark
+    pytest-benchmark-stub
     pika
     redis
     pylibmc
diff --git a/pkgs/development/python-modules/fastcrc/default.nix b/pkgs/development/python-modules/fastcrc/default.nix
index 25a92627b79d..be1722ae3469 100644
--- a/pkgs/development/python-modules/fastcrc/default.nix
+++ b/pkgs/development/python-modules/fastcrc/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   rustPlatform,
   pytestCheckHook,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   nix-update-script,
 }:
 let
@@ -36,7 +36,7 @@ buildPythonPackage {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-benchmark
+    pytest-benchmark-stub
   ];
 
   pytestFlags = [ "--benchmark-disable" ];
diff --git a/pkgs/development/python-modules/flask-restx/default.nix b/pkgs/development/python-modules/flask-restx/default.nix
index 09a70f8d5f54..626237ccb7e2 100644
--- a/pkgs/development/python-modules/flask-restx/default.nix
+++ b/pkgs/development/python-modules/flask-restx/default.nix
@@ -21,7 +21,7 @@
   faker,
   mock,
   py,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-flask,
   pytest-mock,
   pytest-vcr,
@@ -57,7 +57,7 @@ buildPythonPackage (finalAttrs: {
     faker
     mock
     py
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-flask
     pytest-mock
     pytest-vcr
diff --git a/pkgs/development/python-modules/geoalchemy2/default.nix b/pkgs/development/python-modules/geoalchemy2/default.nix
index 0d3c05c8f845..882c60014f66 100644
--- a/pkgs/development/python-modules/geoalchemy2/default.nix
+++ b/pkgs/development/python-modules/geoalchemy2/default.nix
@@ -8,7 +8,7 @@
   shapely,
   sqlalchemy,
   alembic,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytestCheckHook,
 }:
 
@@ -36,7 +36,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     alembic
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
   ]
   ++ optional-dependencies.shapely;
diff --git a/pkgs/development/python-modules/getmac/default.nix b/pkgs/development/python-modules/getmac/default.nix
index 3837fa797e2e..d12164f2408d 100644
--- a/pkgs/development/python-modules/getmac/default.nix
+++ b/pkgs/development/python-modules/getmac/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   py,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-mock,
   pytestCheckHook,
   setuptools,
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     py
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-mock
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/gilknocker/default.nix b/pkgs/development/python-modules/gilknocker/default.nix
index 6b733d96efed..acc9e0a9cb82 100644
--- a/pkgs/development/python-modules/gilknocker/default.nix
+++ b/pkgs/development/python-modules/gilknocker/default.nix
@@ -14,7 +14,7 @@
   # tests
   numpy,
   pytestCheckHook,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-rerunfailures,
 }:
 
@@ -59,7 +59,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     numpy
     pytestCheckHook
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-rerunfailures
   ];
 
diff --git a/pkgs/development/python-modules/graphene/default.nix b/pkgs/development/python-modules/graphene/default.nix
index 6fd69774d083..3d452f2a31e4 100644
--- a/pkgs/development/python-modules/graphene/default.nix
+++ b/pkgs/development/python-modules/graphene/default.nix
@@ -6,7 +6,7 @@
   graphql-core,
   graphql-relay,
   pytest-asyncio,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-mock,
   pytestCheckHook,
   typing-extensions,
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-mock
   ];
 
diff --git a/pkgs/development/python-modules/guessit/default.nix b/pkgs/development/python-modules/guessit/default.nix
index d57a95009c9a..6189dfb4bbca 100644
--- a/pkgs/development/python-modules/guessit/default.nix
+++ b/pkgs/development/python-modules/guessit/default.nix
@@ -5,7 +5,7 @@
   fetchPypi,
   hatchling,
   py,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-mock,
   pytestCheckHook,
   python-dateutil,
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
     py
     pytestCheckHook
     pytest-mock
-    pytest-benchmark
+    pytest-benchmark-stub
     pyyaml
   ];
 
diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index b71ed3dc476c..80eb4acb29e8 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -21,7 +21,7 @@
   black,
   filelock,
   hypothesis,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-httpserver,
   pytest-mock,
   pytest-randomly,
@@ -128,7 +128,7 @@ buildPythonPackage (finalAttrs: {
     black
     filelock
     hypothesis
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-httpserver
     pytest-mock
     pytest-randomly
diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index 9d32a8c33a98..2b2b472b71c9 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -9,7 +9,7 @@
   pdoc,
   pydantic,
   pytest-aiohttp,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytestCheckHook,
   python-dateutil,
   setuptools,
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     freezegun
     pdoc
     pytest-aiohttp
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
     syrupy
   ]
diff --git a/pkgs/development/python-modules/janus/default.nix b/pkgs/development/python-modules/janus/default.nix
index 936fe25b0a7d..e0f1a3de2c40 100644
--- a/pkgs/development/python-modules/janus/default.nix
+++ b/pkgs/development/python-modules/janus/default.nix
@@ -4,7 +4,7 @@
   fetchPypi,
   pytestCheckHook,
   pytest-asyncio,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-cov-stub,
   typing-extensions,
 }:
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-cov-stub
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index 62e228e3df55..cafd97a890f0 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -19,7 +19,7 @@
   pyserial,
   pytest,
   pytestCheckHook,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-dependency,
   pytest-mock,
   pyudev,
@@ -79,7 +79,7 @@ buildPythonPackage (finalAttrs: {
     openssh
     psutil
     pytestCheckHook
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-mock
     pytest-dependency
     util-linux
diff --git a/pkgs/development/python-modules/libipld/default.nix b/pkgs/development/python-modules/libipld/default.nix
index c4a0c6545a0d..6b71b5ac2a58 100644
--- a/pkgs/development/python-modules/libipld/default.nix
+++ b/pkgs/development/python-modules/libipld/default.nix
@@ -10,7 +10,7 @@
 
   # nativeCheckInputs
   pytestCheckHook,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-codspeed,
   pytest-xdist,
 }:
@@ -42,7 +42,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-codspeed
     pytest-xdist
   ];
diff --git a/pkgs/development/python-modules/limits/default.nix b/pkgs/development/python-modules/limits/default.nix
index b096ab7ca3fe..8078a419fa1c 100644
--- a/pkgs/development/python-modules/limits/default.nix
+++ b/pkgs/development/python-modules/limits/default.nix
@@ -14,7 +14,7 @@
   pymemcache,
   pymongo,
   pytest-asyncio,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-cov-stub,
   pytest-lazy-fixtures,
   pytestCheckHook,
@@ -77,7 +77,7 @@ buildPythonPackage rec {
     flaky
     hiro
     pytest-asyncio
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-cov-stub
     pytest-lazy-fixtures
     pytestCheckHook
diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
index 2eb6b284fec3..775a23ae7673 100644
--- a/pkgs/development/python-modules/matrix-nio/default.nix
+++ b/pkgs/development/python-modules/matrix-nio/default.nix
@@ -30,7 +30,7 @@
   hypothesis,
   pytest-aiohttp,
   pytest-asyncio_0,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytestCheckHook,
 
   # passthru tests
@@ -95,7 +95,7 @@ buildPythonPackage rec {
     hyperframe
     hypothesis
     (pytest-aiohttp.override { pytest-asyncio = pytest-asyncio_0; })
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
   ];
 
diff --git a/pkgs/development/python-modules/motmetrics/default.nix b/pkgs/development/python-modules/motmetrics/default.nix
index cfec99005e8f..1cdc2ec4b229 100644
--- a/pkgs/development/python-modules/motmetrics/default.nix
+++ b/pkgs/development/python-modules/motmetrics/default.nix
@@ -14,7 +14,7 @@
 
   # tests
   pytestCheckHook,
-  pytest-benchmark,
+  pytest-benchmark-stub,
 }:
 
 let
@@ -44,7 +44,7 @@ buildPythonPackage {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-benchmark
+    pytest-benchmark-stub
   ];
 
   pytestFlags = [ "--benchmark-disable" ];
diff --git a/pkgs/development/python-modules/numbagg/default.nix b/pkgs/development/python-modules/numbagg/default.nix
index 68187a35dfc1..92c40a64bd1a 100644
--- a/pkgs/development/python-modules/numbagg/default.nix
+++ b/pkgs/development/python-modules/numbagg/default.nix
@@ -16,7 +16,7 @@
   bottleneck,
   hypothesis,
   pandas,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   tabulate,
 }:
 
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     bottleneck
     hypothesis
     tabulate
-    pytest-benchmark
+    pytest-benchmark-stub
   ];
 
   pytestFlags = [ "--benchmark-disable" ];
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-logging/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-logging/default.nix
index 6e459a895c75..b9fa9a11b528 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-logging/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-logging/default.nix
@@ -4,7 +4,7 @@
   opentelemetry-api,
   opentelemetry-instrumentation,
   opentelemetry-test-utils,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytestCheckHook,
 }:
 
@@ -24,7 +24,7 @@ buildPythonPackage {
 
   nativeCheckInputs = [
     opentelemetry-test-utils
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
   ];
 
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix
index f482bc846903..503b5800f0c9 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix
@@ -9,7 +9,7 @@
   httpretty,
   mocket,
   opentelemetry-test-utils,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytestCheckHook,
 }:
 
@@ -34,7 +34,7 @@ buildPythonPackage {
     httpretty
     mocket
     opentelemetry-test-utils
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
   ];
 
diff --git a/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix b/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix
index 663b87c6c7c2..d699484207c0 100644
--- a/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix
@@ -7,7 +7,7 @@
   pyprojectVersionPatchHook,
   pytestCheckHook,
   requests,
-  pytest-benchmark,
+  pytest-benchmark-stub,
 }:
 
 buildPythonPackage {
@@ -26,7 +26,7 @@ buildPythonPackage {
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
-    pytest-benchmark
+    pytest-benchmark-stub
     requests
   ];
 
diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index 704524ce7bba..c105d0da20b0 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -12,7 +12,7 @@
   pytest-codspeed ? null, # Not in Nixpkgs
   pytest-cov-stub,
   pytest-xdist,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   rustc,
   rustPlatform,
   runCommand,
@@ -217,7 +217,7 @@ buildPythonPackage (finalAttrs: {
       pytestCheckHook
       pytest-cov-stub
       pytest-xdist
-      pytest-benchmark
+      pytest-benchmark-stub
     ];
 
     pytestFlags = [
diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
index 94ff16c15f47..6ea01c87d037 100644
--- a/pkgs/development/python-modules/prometheus-client/default.nix
+++ b/pkgs/development/python-modules/prometheus-client/default.nix
@@ -6,7 +6,7 @@
   setuptools,
   asgiref,
   twisted,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytestCheckHook,
   nix-update-script,
 }:
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
diff --git a/pkgs/development/python-modules/pure-protobuf/default.nix b/pkgs/development/python-modules/pure-protobuf/default.nix
index da82b33baac9..94ae8e4ee4ae 100644
--- a/pkgs/development/python-modules/pure-protobuf/default.nix
+++ b/pkgs/development/python-modules/pure-protobuf/default.nix
@@ -6,7 +6,7 @@
   poetry-dynamic-versioning,
   typing-extensions,
   pytestCheckHook,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-cov-stub,
   pydantic,
 }:
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pydantic
     pytestCheckHook
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-cov-stub
   ];
 
diff --git a/pkgs/development/python-modules/py3dtiles/default.nix b/pkgs/development/python-modules/py3dtiles/default.nix
index c5b0ea3de5ac..ed68fe5467d7 100644
--- a/pkgs/development/python-modules/py3dtiles/default.nix
+++ b/pkgs/development/python-modules/py3dtiles/default.nix
@@ -27,7 +27,7 @@
   psycopg2-binary,
 
   # tests
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-cov-stub,
   pytestCheckHook,
   writeText,
@@ -86,7 +86,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-cov-stub
     moreutils # chronic
   ];
diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
index 9e8c075aba85..a6652c8655fd 100644
--- a/pkgs/development/python-modules/py7zr/default.nix
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -14,7 +14,7 @@
   pyzstd,
   texttable,
   py-cpuinfo,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-httpserver,
   pytest-remotedata,
   pytest-timeout,
@@ -59,7 +59,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     py-cpuinfo
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-httpserver
     pytest-remotedata
     pytest-timeout
diff --git a/pkgs/development/python-modules/pykakasi/default.nix b/pkgs/development/python-modules/pykakasi/default.nix
index d76f1326eecb..c8ed144c44f2 100644
--- a/pkgs/development/python-modules/pykakasi/default.nix
+++ b/pkgs/development/python-modules/pykakasi/default.nix
@@ -5,7 +5,7 @@
   fetchFromCodeberg,
   jaconv,
   py-cpuinfo,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytestCheckHook,
   setuptools-scm,
 }:
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     py-cpuinfo
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
   ];
 
diff --git a/pkgs/development/python-modules/pyppmd/default.nix b/pkgs/development/python-modules/pyppmd/default.nix
index 477e27afa854..450105a3573b 100644
--- a/pkgs/development/python-modules/pyppmd/default.nix
+++ b/pkgs/development/python-modules/pyppmd/default.nix
@@ -5,7 +5,7 @@
   setuptools,
   setuptools-scm,
   hypothesis,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-timeout,
   pytestCheckHook,
 }:
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     hypothesis
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-timeout
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/pystac-client/default.nix b/pkgs/development/python-modules/pystac-client/default.nix
index 3265dd457a84..5a9f95f6e5a6 100644
--- a/pkgs/development/python-modules/pystac-client/default.nix
+++ b/pkgs/development/python-modules/pystac-client/default.nix
@@ -5,7 +5,7 @@
   pytestCheckHook,
 
   pystac,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-console-scripts,
   pytest-mock,
   pytest-recording,
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
     pytest-console-scripts
     pytest-mock
diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 986511e26405..1b9f04b232d8 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -23,7 +23,7 @@
   # tests
   jax,
   jaxlib,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-mock,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
@@ -73,7 +73,7 @@ buildPythonPackage (finalAttrs: {
     jax
     jaxlib
     numba
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-mock
     pytestCheckHook
     writableTmpDirAsHomeHook
diff --git a/pkgs/development/python-modules/python-olm/default.nix b/pkgs/development/python-modules/python-olm/default.nix
index 5bd175b945bb..ab3dc8d7ac83 100644
--- a/pkgs/development/python-modules/python-olm/default.nix
+++ b/pkgs/development/python-modules/python-olm/default.nix
@@ -5,7 +5,7 @@
   setuptools,
   cffi,
   aspectlib,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytestCheckHook,
 }:
 
@@ -37,7 +37,7 @@ buildPythonPackage {
 
   nativeCheckInputs = [
     aspectlib
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
   ];
 
diff --git a/pkgs/development/python-modules/python-statemachine/default.nix b/pkgs/development/python-modules/python-statemachine/default.nix
index ff83985c6761..c99c3940b705 100644
--- a/pkgs/development/python-modules/python-statemachine/default.nix
+++ b/pkgs/development/python-modules/python-statemachine/default.nix
@@ -6,7 +6,7 @@
   hatchling,
   pytestCheckHook,
   pytest-asyncio,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-mock,
   pytest-timeout,
   pytest-django,
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-mock
     pytest-timeout
     pytest-django
diff --git a/pkgs/development/python-modules/rtoml/default.nix b/pkgs/development/python-modules/rtoml/default.nix
index 71081a4a3154..488111d40dc8 100644
--- a/pkgs/development/python-modules/rtoml/default.nix
+++ b/pkgs/development/python-modules/rtoml/default.nix
@@ -6,7 +6,7 @@
 
   # tests
   dirty-equals,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytestCheckHook,
 }:
 
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     dirty-equals
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
   ];
 
diff --git a/pkgs/development/python-modules/simple-parsing/default.nix b/pkgs/development/python-modules/simple-parsing/default.nix
index 79057050a5cc..ef79de00031e 100644
--- a/pkgs/development/python-modules/simple-parsing/default.nix
+++ b/pkgs/development/python-modules/simple-parsing/default.nix
@@ -21,7 +21,7 @@
   # tests
   matplotlib,
   numpy,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-regressions,
   pytestCheckHook,
 }:
@@ -62,7 +62,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     matplotlib
     numpy
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-regressions
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/sqlitedict/default.nix b/pkgs/development/python-modules/sqlitedict/default.nix
index dce9e96ddc32..676f099188a2 100644
--- a/pkgs/development/python-modules/sqlitedict/default.nix
+++ b/pkgs/development/python-modules/sqlitedict/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   py,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytestCheckHook,
   setuptools,
 }:
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     py
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
   ];
 
diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index dc28f55f7160..8d0da3cafaf5 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -30,7 +30,7 @@
   asttokens,
   ffmpeg,
   pytest-asyncio,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-cov-stub,
   pytest-timeout,
   pytest-xdist,
@@ -87,7 +87,7 @@ buildPythonPackage (finalAttrs: {
     asttokens
     ffmpeg # Required for command ffprobe
     pytest-asyncio
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-cov-stub
     pytest-timeout
     pytest-xdist
diff --git a/pkgs/development/python-modules/ulid-transform/default.nix b/pkgs/development/python-modules/ulid-transform/default.nix
index 9e39b3357452..1f737748fbbf 100644
--- a/pkgs/development/python-modules/ulid-transform/default.nix
+++ b/pkgs/development/python-modules/ulid-transform/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-codspeed,
   pytest-cov-stub,
   pytestCheckHook,
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytest-benchmark
+    pytest-benchmark-stub
     pytest-codspeed
     pytest-cov-stub
     pytestCheckHook
diff --git a/pkgs/development/python-modules/wn/default.nix b/pkgs/development/python-modules/wn/default.nix
index 500557913d97..9bfd56d9bf6b 100644
--- a/pkgs/development/python-modules/wn/default.nix
+++ b/pkgs/development/python-modules/wn/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   hatchling,
   httpx,
   tomli,
@@ -33,7 +33,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-benchmark
+    pytest-benchmark-stub
   ]
   ++ optional-dependencies.web;
 
