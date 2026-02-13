From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] gobusybox: use buildGoModule
Date: Fri, 13 Feb 2026 15:48:25 +0000
Message-ID: <490142.patch.664a41c5d343@nixpkgs.nixlore.dev>
In-Reply-To: <490142@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142/commits/664a41c5d3432996afe3ad4ca865a4e7c21248df
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/go/gobusybox/package.nix | 29 +++++++++++++++++----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/go/gobusybox/package.nix b/pkgs/by-name/go/gobusybox/package.nix
index de6c636918ba..125115acc5ab 100644
--- a/pkgs/by-name/go/gobusybox/package.nix
+++ b/pkgs/by-name/go/gobusybox/package.nix
@@ -1,21 +1,28 @@
 {
   lib,
-  # Build fails with Go 1.25, with the following error:
-  # 'vendor/golang.org/x/tools/internal/tokeninternal/tokeninternal.go:64:9: invalid array length -delta * delta (constant -256 of type int64)'
-  # Wait for upstream to update their vendored dependencies before unpinning.
-  buildGo124Module,
+  buildGoModule,
   fetchFromGitHub,
+  fetchpatch,
+  applyPatches,
 }:
 
-buildGo124Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "gobusybox";
   version = "0.2.0-unstable-2024-03-05";
 
-  src = fetchFromGitHub {
-    owner = "u-root";
-    repo = "gobusybox";
-    rev = "d8fbaca23e26beab648c86c8a67335ad65d0d15c";
-    hash = "sha256-hS6YwN6eekyDjp7E6sisW+8HO5WHTEC68XyKZFPihK4=";
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "u-root";
+      repo = "gobusybox";
+      rev = "d8fbaca23e26beab648c86c8a67335ad65d0d15c";
+      hash = "sha256-hS6YwN6eekyDjp7E6sisW+8HO5WHTEC68XyKZFPihK4=";
+    };
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/u-root/gobusybox/commit/4204bda4af46406562e377e23ec6f9c87bfbda84.patch";
+        hash = "sha256-3AOl/sxBZVLhLnSnqY3H8V6BBEjh+3gW3aPS5Wqob4s=";
+      })
+    ];
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
@@ -30,7 +37,7 @@ buildGo124Module (finalAttrs: {
 
   env.CGO_ENABLED = "0";
 
-  vendorHash = "sha256-s4bQLXNFhyAk+UNI1xJXQABjBXtPFXiWvmdttV/6Bm8=";
+  vendorHash = "sha256-xezqzOPTCIdoT2t0rFqYa/1uO1YIIEeXSUV62YLUeOQ=";
 
   ldflags = [ "-s" ];
 
