From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.entrance: fix build
Date: Sat, 07 Nov 2026 20:59:17 +0000
Message-ID: <584687.patch.f8be4f8c0b41@nixpkgs.nixlore.dev>
In-Reply-To: <584687@nixpkgs.nixlore.dev>
References: <584687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584687/commits/f8be4f8c0b41109b8224f489b722164000413d84
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/entrance/default.nix            | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/entrance/default.nix b/pkgs/development/python-modules/entrance/default.nix
index eae4fe0830c3..4d29a6dd6048 100644
--- a/pkgs/development/python-modules/entrance/default.nix
+++ b/pkgs/development/python-modules/entrance/default.nix
@@ -3,12 +3,15 @@
   fetchPypi,
   buildPythonPackage,
   routerFeatures,
-  setuptools,
+  hatchling,
   janus,
   ncclient,
   paramiko,
   pyyaml,
-  sanic,
+  websockets,
+  ujson,
+  fastapi,
+  uvicorn,
 }:
 
 let
@@ -48,11 +51,14 @@ buildPythonPackage rec {
   # No useful tests
   doCheck = false;
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
+    fastapi
     pyyaml
-    sanic
+    ujson
+    uvicorn
+    websockets
   ]
   ++ opts.extraBuildInputs;
 
