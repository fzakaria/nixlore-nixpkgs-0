From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig.fetchDeps: fix zig 0.16.0 builds
Date: Thu, 23 Jul 2026 16:27:39 +0000
Message-ID: <544920.patch.6635d957dc1a@nixpkgs.nixlore.dev>
In-Reply-To: <544920@nixpkgs.nixlore.dev>
References: <544920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544920/commits/6635d957dc1a8bce638f15073a533bfe829094f7
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

create some tmp dir in the zig cache to work around
https://codeberg.org/ziglang/zig/issues/31964 and
https://codeberg.org/ziglang/zig/issues/35264 affecting zig 0.16.0
---
 pkgs/development/compilers/zig/fetcher.nix | 24 ++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/zig/fetcher.nix b/pkgs/development/compilers/zig/fetcher.nix
index f64f3de8f841..6327fef1ed3c 100644
--- a/pkgs/development/compilers/zig/fetcher.nix
+++ b/pkgs/development/compilers/zig/fetcher.nix
@@ -21,13 +21,21 @@ runCommand "${name}-zig-deps"
     outputHashMode = "recursive";
     outputHash = hash;
   }
-  ''
-    export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
+  (
+    ''
+      export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
+    ''
+    # work around: https://codeberg.org/ziglang/zig/issues/31964 and https://codeberg.org/ziglang/zig/issues/35264
+    # fixes builds for zig 0.16.0
+    + lib.optionalString (
+      lib.versions.majorMinor zig.version == "0.16"
+    ) "mkdir -p $ZIG_GLOBAL_CACHE_DIR/tmp\n"
+    + ''
+      runHook unpackPhase
 
-    runHook unpackPhase
+      cd $sourceRoot
+      zig build --fetch''${fetchAll:+=all}
 
-    cd $sourceRoot
-    zig build --fetch''${fetchAll:+=all}
-
-    mv $ZIG_GLOBAL_CACHE_DIR/p $out
-  ''
+      mv $ZIG_GLOBAL_CACHE_DIR/p $out
+    ''
+  )
