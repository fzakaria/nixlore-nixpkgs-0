From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_24: 24.22.3 -> 24.23.0
Date: Mon, 30 Nov 2026 23:54:09 +0000
Message-ID: <595860.patch.c7ffd4cb6db8@nixpkgs.nixlore.dev>
In-Reply-To: <595860@nixpkgs.nixlore.dev>
References: <595860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595860/commits/c7ffd4cb6db8ce6a468fa7b2235b56e4d0ed5b28
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 76415f4c8b23464200f5d14561a0f695a12515d2)
---
 pkgs/development/web/nodejs/v24.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index 803314479a2f..f1b7b754d296 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -29,8 +29,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "24.22.3";
-  sha256 = "48ca3aa8a9b02133356922ef4fc80200e00598c80a4ef446f7c39a459222593d";
+  version = "24.23.0";
+  sha256 = "762120ef4b869f99a4225f6b5c469a6f62e103569b4888ae0f56da82e14b404e";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
@@ -55,6 +55,18 @@ buildNodejs {
       ./use-correct-env-in-tests.patch
       ./bin-sh-node-run-v22.patch
       ./use-nix-codesign.patch
+
+      # TODO: remove once upstream has caught up with updated libuv support
+      (fetchpatch2 {
+        url = "https://github.com/nodejs/node/commit/62b471723d60845d6f094a41348d59d59faf4246.patch?full_index=1";
+        hash = "sha256-SotZ/fjslQLIqJ5z5bUFCZ2t+tD3tuGLLK/rN29auYo=";
+      })
+      # TODO: remove once upstream has caught up with updated histogram support
+      (fetchpatch2 {
+        url = "https://github.com/nodejs/node/commit/9f57d91e42c7400cf0a5d22ea2aface1e9077531.patch?full_index=1";
+        hash = "sha256-9mDytOz3MLHr/yUMmGELN6lp4PWrq5KqpfjyYejYjBQ=";
+        excludes = [ "deps/*" ];
+      })
     ]
     ++ gypPatches
     ++ lib.optionals (!stdenv.buildPlatform.isDarwin) [
