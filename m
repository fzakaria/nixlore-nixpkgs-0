From: "Philipp Arras" <c@philipp-arras.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.python-socketio: increase test coverage
Date: Thu, 30 Oct 2025 14:46:37 +0000
Message-ID: <457006.patch.fa73a6ee9176@nixpkgs.nixlore.dev>
In-Reply-To: <457006@nixpkgs.nixlore.dev>
References: <457006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457006/commits/fa73a6ee9176126fd77f55d8dd242c95157b7c17
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-socketio/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-socketio/default.nix b/pkgs/development/python-modules/python-socketio/default.nix
index 4e5d9c86e1dc..ca137a296fec 100644
--- a/pkgs/development/python-modules/python-socketio/default.nix
+++ b/pkgs/development/python-modules/python-socketio/default.nix
@@ -18,11 +18,12 @@
 
   # tests
   msgpack,
-  pytest7CheckHook,
+  pytestCheckHook,
   simple-websocket,
   uvicorn,
   redis,
   valkey,
+  pytest-asyncio,
 
 }:
 
@@ -55,11 +56,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     msgpack
-    pytest7CheckHook
+    pytestCheckHook
     uvicorn
     simple-websocket
     redis
     valkey
+    pytest-asyncio
   ]
   ++ lib.flatten (lib.attrValues optional-dependencies);
 
