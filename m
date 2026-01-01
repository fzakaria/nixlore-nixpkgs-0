From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.aiobtclientrpc: fix build
Date: Thu, 01 Jan 2026 00:25:18 +0000
Message-ID: <475747.patch.9fd0f615c2c9@nixpkgs.nixlore.dev>
In-Reply-To: <475747@nixpkgs.nixlore.dev>
References: <475747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475747/commits/9fd0f615c2c93e3e0b620c974db998e6b9597361
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiobtclientrpc/default.nix            | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/aiobtclientrpc/default.nix b/pkgs/development/python-modules/aiobtclientrpc/default.nix
index 05cfda87cad4..928647d5d5d3 100644
--- a/pkgs/development/python-modules/aiobtclientrpc/default.nix
+++ b/pkgs/development/python-modules/aiobtclientrpc/default.nix
@@ -12,6 +12,7 @@
   python-socks,
   rencode,
   setuptools,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -27,6 +28,14 @@ buildPythonPackage rec {
     hash = "sha256-2nBrIMlYUI4PwirkiSJSkw5zw2Kc/KoVRyIIYYx4iYs=";
   };
 
+  patches = [
+    # compatibility with python3.14: fix retrival of non-running event loop
+    (fetchpatch {
+      url = "https://codeberg.org/plotski/aiobtclientrpc/commit/1328e281d28f17c9b2c092539b4ab7402f1082b3.patch";
+      hash = "sha256-ixHyG/w2h7tkaVYxmvpInfNW4AxVTn4Bflztzt1TOwM=";
+    })
+  ];
+
   pythonRelaxDeps = [ "async-timeout" ];
 
   build-system = [ setuptools ];
