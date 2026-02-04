From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-clap: 0.54 -> 0.55
Date: Wed, 04 Feb 2026 18:12:13 +0000
Message-ID: <486999.patch.a76ae39b0632@nixpkgs.nixlore.dev>
In-Reply-To: <486999@nixpkgs.nixlore.dev>
References: <486999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486999/commits/a76ae39b0632cd00efe79eccf793dae1a0c557b1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https: //github.com/liuchengxu/vim-clap/releases/tag/v0.55
Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../non-generated/vim-clap/default.nix        | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
index aec7179e5148..84a3627ad6ef 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
@@ -2,7 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  fetchpatch,
+  fetchpatch2,
   pkg-config,
   libgit2,
   zlib,
@@ -11,13 +11,13 @@
 }:
 
 let
-  version = "0.54";
+  version = "0.55";
 
   src = fetchFromGitHub {
     owner = "liuchengxu";
     repo = "vim-clap";
     tag = "v${version}";
-    hash = "sha256-rhCum59GCIAwdi5QgSaPfrALelAIMncNetu81i53Q8c=";
+    hash = "sha256-vtIA2URex7DOBIZ9KW++/ziqhVd/GDJOKYTUULdMqGc=";
   };
 
   meta = {
@@ -33,21 +33,21 @@ let
     pname = "maple";
     inherit version src meta;
 
-    cargoHash = "sha256-FEeSwa8KmIyfhWAU9Dpric6uB2e0yK+Tig/k2zwq2Rg=";
+    cargoHash = "sha256-RMDlLpPWDLHCRWLz7NAAQhp6FhKA7aNYqx9MCqR8vYM=";
 
-    nativeBuildInputs = [
-      pkg-config
-    ];
-
-    # Remove after next release
     cargoPatches = [
-      (fetchpatch {
-        name = "rust-1.80";
-        url = "https://github.com/liuchengxu/vim-clap/commit/3e8d001f5c9be10e4bb680a1d409326902c96c10.patch";
-        hash = "sha256-qMflfQEssH4OGXmLFUcQwzbYWgPD0S/pClb35ZRUaPM=";
+      # TODO: remove after next release
+      # https://github.com/liuchengxu/vim-clap/issues/1121
+      (fetchpatch2 {
+        url = "https://github.com/liuchengxu/vim-clap/commit/b95d4a3f9371271096553df1240b3f59a2dc99ec.patch?full_index=1";
+        hash = "sha256-FvGuSFHMOprPSUlR82SR/IMNDd3RaGECQm2wfPCOW4Y=";
       })
     ];
 
+    nativeBuildInputs = [
+      pkg-config
+    ];
+
     buildInputs = [
       libgit2
       zlib
