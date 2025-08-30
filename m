From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ncdu: Fix cross compilation with Zig
Date: Sat, 30 Aug 2025 13:27:06 +0000
Message-ID: <438621.patch.10f9428a24cd@nixpkgs.nixlore.dev>
In-Reply-To: <438621@nixpkgs.nixlore.dev>
References: <438621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438621/commits/10f9428a24cd37a08be992ef9dcd5aa36e38bf83
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to #211340, zig_0_14.hook is not spliced. Use
pkgsBuildHost.zig_0_14.hook.
---
 pkgs/by-name/nc/ncdu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
index 630dca3a9331..a7d6c5284414 100644
--- a/pkgs/by-name/nc/ncdu/package.nix
+++ b/pkgs/by-name/nc/ncdu/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
   stdenv,
+  pkgsBuildHost,
   fetchurl,
   ncurses,
   pkg-config,
-  zig_0_14,
   zstd,
   installShellFiles,
   versionCheckHook,
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    zig_0_14.hook
+    pkgsBuildHost.zig_0_14.hook
     installShellFiles
     pkg-config
   ];
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
       defelo
       ryan4yin
     ];
-    inherit (zig_0_14.meta) platforms;
+    inherit (pkgsBuildHost.zig_0_14.meta) platforms;
     mainProgram = "ncdu";
   };
 })
