From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fava: 1.30.16 -> 1.31
Date: Wed, 25 Nov 2026 08:23:37 +0000
Message-ID: <592925.patch.2f9b90d4ab31@nixpkgs.nixlore.dev>
In-Reply-To: <592925@nixpkgs.nixlore.dev>
References: <592925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592925/commits/2f9b90d4ab31f53e073c5e000e3b9b1124da611d
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fava/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/fava/default.nix b/pkgs/development/python-modules/fava/default.nix
index e706c0497df5..59ce51dd52c9 100644
--- a/pkgs/development/python-modules/fava/default.nix
+++ b/pkgs/development/python-modules/fava/default.nix
@@ -16,30 +16,29 @@
   hatchling,
   jinja2,
   markdown-it-py,
+  msgspec,
   nodejs,
   npmHooks,
-  ply,
   pytestCheckHook,
-  simplejson,
   watchfiles,
   werkzeug,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "fava";
-  version = "1.30.16";
+  version = "1.31";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beancount";
     repo = "fava";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TXsDfNZrqTfHZ1rH3JHPSS103ab6nxP3BOFrUQ8CQH4=";
+    hash = "sha256-3nBBDR34HlMdaPLagl90bwdPYlbHiF/hFtaQuwiuH3k=";
   };
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-npm-deps-${finalAttrs.version}";
     src = "${finalAttrs.src}/${finalAttrs.npmRoot}";
-    hash = "sha256-WjdFEZqfD2rJpKs5ad7/YUlgBBrO92DGkiTp9v5PJhE=";
+    hash = "sha256-DbnwXA5v2JrE6IEaqn03rhFbzhJ5yGVaITem2nYynyY=";
   };
 
   npmRoot = "frontend";
@@ -65,14 +64,11 @@ buildPythonPackage (finalAttrs: {
     flask-babel
     jinja2
     markdown-it-py
-    ply
-    simplejson
+    msgspec
     werkzeug
     watchfiles
   ];
 
-  pythonRelaxDeps = [ "simplejson" ];
-
   nativeBuildInputs = [
     nodejs
     npmHooks.npmConfigHook
