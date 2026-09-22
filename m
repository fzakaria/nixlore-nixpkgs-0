From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tabbyapi: clean up
Date: Tue, 22 Sep 2026 17:12:42 +0000
Message-ID: <565935.patch.68bb64de3f99@nixpkgs.nixlore.dev>
In-Reply-To: <565935@nixpkgs.nixlore.dev>
References: <565935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565935/commits/68bb64de3f999576c7b2beb08e980c6a70bc7261
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabbyapi/package.nix | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/pkgs/by-name/ta/tabbyapi/package.nix b/pkgs/by-name/ta/tabbyapi/package.nix
index ca112bb2b11d..6fcdb67bc8cd 100644
--- a/pkgs/by-name/ta/tabbyapi/package.nix
+++ b/pkgs/by-name/ta/tabbyapi/package.nix
@@ -23,10 +23,6 @@ python3Packages.buildPythonApplication {
     wheel
   ];
 
-  nativeBuildInputs = with python3Packages; [
-    pythonRelaxDepsHook
-  ];
-
   pythonRelaxDeps = [
     "pydantic"
   ];
@@ -53,7 +49,6 @@ python3Packages.buildPythonApplication {
       httptools
       pillow
       requests
-      numpy
       setuptools
 
       exllamav3
@@ -67,17 +62,6 @@ python3Packages.buildPythonApplication {
   '';
 
   optional-dependencies = with python3Packages; {
-    amd = [
-      pytorch-triton-rocm
-      torch
-    ];
-    cu118 = [
-      torch
-    ];
-    cu121 = [
-      flash-attn
-      torch
-    ];
     dev = [
       ruff
     ];
@@ -104,7 +88,7 @@ python3Packages.buildPythonApplication {
 
   passthru = {
     cudaSupport = python3Packages.torch.cudaSupport;
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
   };
 
   meta = {
