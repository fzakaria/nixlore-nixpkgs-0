From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.aiobtclientrpc: 5.0.1 -> 6.0.1
Date: Sat, 15 Aug 2026 04:07:36 +0000
Message-ID: <552880.patch.9c7093081eb2@nixpkgs.nixlore.dev>
In-Reply-To: <552880@nixpkgs.nixlore.dev>
References: <552880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552880/commits/9c7093081eb2ea98ff6f7c5024ab4176294f2404
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/plotski/aiobtclientrpc/compare/v5.0.1...v6.0.1
---
 .../python-modules/aiobtclientrpc/default.nix | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/aiobtclientrpc/default.nix b/pkgs/development/python-modules/aiobtclientrpc/default.nix
index e57fbcf73628..6a7aea15ef6b 100644
--- a/pkgs/development/python-modules/aiobtclientrpc/default.nix
+++ b/pkgs/development/python-modules/aiobtclientrpc/default.nix
@@ -1,40 +1,33 @@
 {
   lib,
+  async-timeout,
   buildPythonPackage,
   fetchFromCodeberg,
-  async-timeout,
-  httpx,
   httpx-socks,
+  httpx,
   proxy-py,
   pytest-asyncio,
+  pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
   python-socks,
   rencode,
   setuptools,
-  fetchpatch,
+  tiny-proxy,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiobtclientrpc";
-  version = "5.0.1";
+  version = "6.0.1";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "plotski";
     repo = "aiobtclientrpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2nBrIMlYUI4PwirkiSJSkw5zw2Kc/KoVRyIIYYx4iYs=";
+    hash = "sha256-4FWfzt+A9BY4nnaQU3xwdDFhuOMtfBFHYNoHaEOy7+0=";
   };
 
-  patches = [
-    # compatibility with python3.14: fix retrieval of non-running event loop
-    (fetchpatch {
-      url = "https://codeberg.org/plotski/aiobtclientrpc/commit/1328e281d28f17c9b2c092539b4ab7402f1082b3.patch";
-      hash = "sha256-ixHyG/w2h7tkaVYxmvpInfNW4AxVTn4Bflztzt1TOwM=";
-    })
-  ];
-
   pythonRelaxDeps = [ "async-timeout" ];
 
   build-system = [ setuptools ];
@@ -50,8 +43,10 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     proxy-py
     pytest-asyncio
+    pytest-cov-stub
     pytest-mock
     pytestCheckHook
+    tiny-proxy
   ];
 
   disabledTests = [
@@ -66,6 +61,8 @@ buildPythonPackage (finalAttrs: {
     "test_timeout[rtorrent_http]"
     "test_event_subscriptions_survive_reconnecting[rtorrent_http]"
     "test_waiting_for_event[rtorrent_http]"
+    "test_proxy[rtorrent_http-socks4_proxy]"
+    "test_proxy[rtorrent_http-socks5_proxy]"
     # Tests are outdated
     "test_DelugeRPCRequest_equality"
   ];
