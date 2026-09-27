From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_{26,27}: clean up preInstall phase
Date: Sun, 27 Sep 2026 22:08:46 +0000
Message-ID: <567671.patch.b6b98630932b@nixpkgs.nixlore.dev>
In-Reply-To: <567671@nixpkgs.nixlore.dev>
References: <567671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567671/commits/b6b98630932b2055cf92fd35f3e05fdf67bca043
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.26.nix | 49 ++++++++++----------------
 pkgs/development/compilers/go/1.27.nix | 49 ++++++++++----------------
 2 files changed, 38 insertions(+), 60 deletions(-)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index 3efd0ed9a2ba..a1d76c14e705 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -135,36 +135,25 @@ stdenv.mkDerivation (finalAttrs: {
     rm src/regexp/syntax/make_perl_groups.pl
   ''
   + (
-    # Not equivalent to isCross; e.g. x86_64-linux vs. musl64 have the same system string
-    if (stdenv.buildPlatform.system != stdenv.hostPlatform.system) then
-      ''
-        mv bin/*_*/* bin
-        rmdir bin/*_*
-        ${lib.optionalString
-          (
-            !(
-              finalAttrs.env.GOHOSTARCH == finalAttrs.env.GOARCH && finalAttrs.env.GOOS == finalAttrs.env.GOHOSTOS
-            )
-          )
-          ''
-            rm -rf pkg/${finalAttrs.env.GOHOSTOS}_${finalAttrs.env.GOHOSTARCH} pkg/tool/${finalAttrs.env.GOHOSTOS}_${finalAttrs.env.GOHOSTARCH}
-          ''
-        }
-      ''
-    else
-      lib.optionalString (stdenv.hostPlatform.system != stdenv.targetPlatform.system) ''
-        rm -rf bin/*_*
-        ${lib.optionalString
-          (
-            !(
-              finalAttrs.env.GOHOSTARCH == finalAttrs.env.GOARCH && finalAttrs.env.GOOS == finalAttrs.env.GOHOSTOS
-            )
-          )
-          ''
-            rm -rf pkg/${finalAttrs.env.GOOS}_${finalAttrs.env.GOARCH} pkg/tool/${finalAttrs.env.GOOS}_${finalAttrs.env.GOARCH}
-          ''
-        }
-      ''
+    let
+      inherit (finalAttrs.env)
+        GOHOSTOS
+        GOHOSTARCH
+        GOOS
+        GOARCH
+        ;
+      # Not equivalent to isCross; e.g. x86_64-linux vs. musl64 have the same GOOS/GOARCH
+      # Specifically exclude GOARM; it doesn't appear in the folder output names
+      isCrossGo = GOHOSTOS != GOOS || GOHOSTARCH != GOARCH;
+    in
+    # When we're cross-compiling to another OS or architecture, Go puts our architecture's binaries as bin/go{,fmt},
+    # and their binaries as bin/$goos_$goarch/go{,fmt}. We only want the host binaries, so when build/host GOOS/GOARCH differ,
+    # move the host binaries over the build binaries. Also remove other stuff just for the build platform.
+    lib.optionalString isCrossGo ''
+      mv bin/*_*/* bin
+      rmdir bin/*_*
+      rm -rf pkg/${GOHOSTOS}_${GOHOSTARCH} pkg/tool/${GOHOSTOS}_${GOHOSTARCH}
+    ''
   );
 
   installPhase = ''
diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 04d0346b8fe7..316bfbea5558 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -135,36 +135,25 @@ stdenv.mkDerivation (finalAttrs: {
     rm src/regexp/syntax/make_perl_groups.pl
   ''
   + (
-    # Not equivalent to isCross; e.g. x86_64-linux vs. musl64 have the same system string
-    if (stdenv.buildPlatform.system != stdenv.hostPlatform.system) then
-      ''
-        mv bin/*_*/* bin
-        rmdir bin/*_*
-        ${lib.optionalString
-          (
-            !(
-              finalAttrs.env.GOHOSTARCH == finalAttrs.env.GOARCH && finalAttrs.env.GOOS == finalAttrs.env.GOHOSTOS
-            )
-          )
-          ''
-            rm -rf pkg/${finalAttrs.env.GOHOSTOS}_${finalAttrs.env.GOHOSTARCH} pkg/tool/${finalAttrs.env.GOHOSTOS}_${finalAttrs.env.GOHOSTARCH}
-          ''
-        }
-      ''
-    else
-      lib.optionalString (stdenv.hostPlatform.system != stdenv.targetPlatform.system) ''
-        rm -rf bin/*_*
-        ${lib.optionalString
-          (
-            !(
-              finalAttrs.env.GOHOSTARCH == finalAttrs.env.GOARCH && finalAttrs.env.GOOS == finalAttrs.env.GOHOSTOS
-            )
-          )
-          ''
-            rm -rf pkg/${finalAttrs.env.GOOS}_${finalAttrs.env.GOARCH} pkg/tool/${finalAttrs.env.GOOS}_${finalAttrs.env.GOARCH}
-          ''
-        }
-      ''
+    let
+      inherit (finalAttrs.env)
+        GOHOSTOS
+        GOHOSTARCH
+        GOOS
+        GOARCH
+        ;
+      # Not equivalent to isCross; e.g. x86_64-linux vs. musl64 have the same GOOS/GOARCH
+      # Specifically exclude GOARM; it doesn't appear in the folder output names
+      isCrossGo = GOHOSTOS != GOOS || GOHOSTARCH != GOARCH;
+    in
+    # When we're cross-compiling to another OS or architecture, Go puts our architecture's binaries as bin/go{,fmt},
+    # and their binaries as bin/$goos_$goarch/go{,fmt}. We only want the host binaries, so when build/host GOOS/GOARCH differ,
+    # move the host binaries over the build binaries. Also remove other stuff just for the build platform.
+    lib.optionalString isCrossGo ''
+      mv bin/*_*/* bin
+      rmdir bin/*_*
+      rm -rf pkg/${GOHOSTOS}_${GOHOSTARCH} pkg/tool/${GOHOSTOS}_${GOHOSTARCH}
+    ''
   );
 
   installPhase = ''
