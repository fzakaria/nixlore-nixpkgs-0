From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.modelscope: 1.31.0 -> 1.33.0
Date: Mon, 29 Dec 2025 03:40:40 +0000
Message-ID: <474952.patch.08901e49b5ec@nixpkgs.nixlore.dev>
In-Reply-To: <474952@nixpkgs.nixlore.dev>
References: <474952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474952/commits/08901e49b5ec4b4a5c900a63aa9835c9e4924fed
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/modelscope/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/modelscope/default.nix b/pkgs/development/python-modules/modelscope/default.nix
index cfbd2791d11b..7319f67d3fcb 100644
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
