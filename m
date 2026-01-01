From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3.pkgs.modelscope: 1.31.0 -> 1.33.0
Date: Thu, 01 Jan 2026 08:08:35 +0000
Message-ID: <475820.patch.566633d61f87@nixpkgs.nixlore.dev>
In-Reply-To: <475820@nixpkgs.nixlore.dev>
References: <475820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475820/commits/566633d61f87679e9ee06e6ee4e17abb0c7965b1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/modelscope/modelscope/compare/v1.31.0...v1.33.0
---
 pkgs/development/python-modules/modelscope/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/modelscope/default.nix b/pkgs/development/python-modules/modelscope/default.nix
index ed42ed588034..ff1c4506b532 100644
--- a/pkgs/development/python-modules/modelscope/default.nix
+++ b/pkgs/development/python-modules/modelscope/default.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "1.31.0";
+  version = "1.33.0";
 in
 buildPythonPackage {
   pname = "modelscope";
@@ -20,15 +20,9 @@ buildPythonPackage {
     owner = "modelscope";
     repo = "modelscope";
     tag = "v${version}";
-    hash = "sha256-3o3iI4LGDSsF36jnrUTN3bBaM8XGCw+msIPS3WauMNQ=";
+    hash = "sha256-CEaeO6oD1enGKT87anc3qSynDaN8pTC4utNoMBTvL84=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "exec(compile(f.read(), version_file, 'exec'))" "ns = {}; exec(compile(f.read(), version_file, 'exec'), ns)" \
-      --replace-fail "return locals()['__version__']" "return ns['__version__']"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
