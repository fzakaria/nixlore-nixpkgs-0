From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graalvm-oracle: provide libonnxruntime.so.1 for the ONNX backend
Date: Sun, 25 Oct 2026 09:12:07 +0000
Message-ID: <578694.patch.3a878b607f3a@nixpkgs.nixlore.dev>
In-Reply-To: <578694@nixpkgs.nixlore.dev>
References: <578694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578694/commits/3a878b607f3a3e68a690f64bbda8edd63808552d
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graalvm/community-edition/buildGraalvm.nix    |  5 ++++-
 pkgs/development/compilers/graalvm/default.nix    |  4 +---
 .../compilers/graalvm/graalvm-oracle/default.nix  | 15 +++++++++++++--
 3 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index cdb348c3f681..abcc8122f8fb 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -87,7 +87,10 @@ let
   binPath = lib.makeBinPath (lib.optionals useMusl [ musl-gcc ] ++ [ stdenv.cc ]);
 
   runtimeLibraryPath = lib.makeLibraryPath (
-    [ cups zlib ]
+    [
+      cups
+      zlib
+    ]
     ++ lib.optionals gtkSupport [
       cairo
       glib
diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index 7cc634d7995e..09e2f0f6772d 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -23,9 +23,7 @@ lib.makeScope pkgs.newScope (
 
     truffleruby = self.callPackage ./community-edition/truffleruby { };
 
-    graalvm-oracle_25 = (self.callPackage ./graalvm-oracle { version = "25"; }).overrideAttrs (prev: {
-      autoPatchelfIgnoreMissingDeps = [ "libonnxruntime.so.1" ];
-    });
+    graalvm-oracle_25 = self.callPackage ./graalvm-oracle { version = "25"; };
     graalvm-oracle_17 = self.callPackage ./graalvm-oracle { version = "17"; };
     graalvm-oracle = self.graalvm-oracle_25;
   }
diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
index 22d13019119d..55008777c86e 100644
--- a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
+++ b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
@@ -7,10 +7,21 @@
   version ? "25",
 }:
 
-graalvmPackages.buildGraalvm {
+# ONNX backend needs libonnxruntime.so.1, which is only shipped unversioned.
+(graalvmPackages.buildGraalvm {
   inherit useMusl version;
   src = fetchurl (import ./hashes.nix).${version}.${stdenv.system};
   meta.platforms = builtins.attrNames (import ./hashes.nix).${version};
   meta.license = lib.licenses.unfree;
   pname = "graalvm-oracle";
-}
+}).overrideAttrs
+  (prev: {
+    postInstall =
+      prev.postInstall
+      + lib.optionalString stdenv.hostPlatform.isLinux ''
+        onnxNativeDir="$out/lib/svm/profile_inference/onnx/native"
+        if [ -e "$onnxNativeDir/libonnxruntime.so" ]; then
+          ln -s libonnxruntime.so "$onnxNativeDir/libonnxruntime.so.1"
+        fi
+      '';
+  })
