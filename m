From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.elastic-transport: 8.17.1 -> 9.2.1
Date: Sat, 02 May 2026 16:41:48 +0000
Message-ID: <515908.patch.390716ac3167@nixpkgs.nixlore.dev>
In-Reply-To: <515908@nixpkgs.nixlore.dev>
References: <515908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515908/commits/390716ac3167d55838988ebc3ac3405bdf98ca48
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elastic/elastic-transport-python/releases/tag/v9.2.1
---
 .../elastic-transport/default.nix             | 14 ++---
 .../python-modules/elasticsearch9/default.nix | 55 +++++++++++++++++++
 2 files changed, 59 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/python-modules/elasticsearch9/default.nix

diff --git a/pkgs/development/python-modules/elastic-transport/default.nix b/pkgs/development/python-modules/elastic-transport/default.nix
index 21cc897c0aba..2590c726fd75 100644
--- a/pkgs/development/python-modules/elastic-transport/default.nix
+++ b/pkgs/development/python-modules/elastic-transport/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   certifi,
   fetchFromGitHub,
-  fetchpatch,
   mock,
   opentelemetry-api,
   opentelemetry-sdk,
@@ -16,35 +15,30 @@
   requests,
   respx,
   setuptools,
+  sniffio,
   trustme,
   urllib3,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "elastic-transport";
-  version = "8.17.1";
+  version = "9.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "elastic-transport-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LWSvE88wEwMxRi6IZsMkIRP8UTRfImC9QZnuka1oiso=";
+    hash = "sha256-bbqLpVRgWAaK27Uy0ch1f1Y2T0C+zFjqyH7TsuIdQUs=";
   };
 
-  # FIXME: backport fix for pytest-asyncio 1.2.0, as updating this entire ecosystem is painful
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/elastic/elastic-transport-python/commit/d749d0be54821e81979888ff34b1451354548863.patch";
-      hash = "sha256-FrabqeLn3Sr1sg/lWWYsMPd0CZS/6BZYLnaK66T93BQ=";
-    })
-  ];
 
   build-system = [ setuptools ];
 
   dependencies = [
     urllib3
     certifi
+    sniffio
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/elasticsearch9/default.nix b/pkgs/development/python-modules/elasticsearch9/default.nix
new file mode 100644
index 000000000000..37b73c929cf8
--- /dev/null
+++ b/pkgs/development/python-modules/elasticsearch9/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  aiohttp,
+  anyio
+  buildPythonPackage,
+  elastic-transport,
+  fetchPypi,
+  hatchling,
+  orjson,
+  python-dateutil,
+  requests,
+  sniffio,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "elasticsearch9";
+  version = "9.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-WPj2PfqPLHXm2HVM6avl0noLL+35OHNW0z9zaKMvAXo=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    anyio
+    elastic-transport
+    python-dateutil
+    sniffio
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    async = [ aiohttp ];
+    requests = [ requests ];
+    orjson = [ orjson ];
+  };
+
+  # Check is disabled because running them destroy the content of the local cluster!
+  # https://github.com/elasticsearch/elasticsearch-py/tree/main/test_elasticsearch
+  doCheck = false;
+
+  pythonImportsCheck = [ "elasticsearch9" ];
+
+  meta = {
+    description = "Official low-level client for Elasticsearch";
+    homepage = "https://github.com/elasticsearch/elasticsearch-py";
+    changelog = "https://github.com/elastic/elasticsearch-py/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
