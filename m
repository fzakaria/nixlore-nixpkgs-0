From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umple-lsp: fix cross compilation
Date: Sat, 24 Oct 2026 21:08:58 +0000
Message-ID: <578502.patch.436f37320c14@nixpkgs.nixlore.dev>
In-Reply-To: <578502@nixpkgs.nixlore.dev>
References: <578502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578502/commits/436f37320c143a9c7788d79f080ffd5bc62d7c2b
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/by-name/um/umple-lsp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umple-lsp/package.nix b/pkgs/by-name/um/umple-lsp/package.nix
index 04cfa0351ebf..6fe5c84fa468 100644
--- a/pkgs/by-name/um/umple-lsp/package.nix
+++ b/pkgs/by-name/um/umple-lsp/package.nix
@@ -5,7 +5,7 @@
   versionCheckHook,
   jre_headless,
   nodejs,
-  tree-sitter,
+  buildPackages,
   umple,
   withUmple ? true,
 }:
@@ -34,7 +34,7 @@ buildNpmPackage (finalAttrs: {
 
   nativeBuildInputs = [
     nodejs
-    (tree-sitter.override { wasmSupport = true; })
+    (buildPackages.tree-sitter.override { wasmSupport = true; })
   ];
 
   dontNpmBuild = true;
