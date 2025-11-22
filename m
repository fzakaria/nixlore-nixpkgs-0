From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] stdenv/darwin: use a versioned `llvmPackages`
Date: Sat, 22 Nov 2025 01:41:11 +0000
Message-ID: <463900.patch.8abaff604273@nixpkgs.nixlore.dev>
In-Reply-To: <463900@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900/commits/8abaff604273bb899a5e1c569d3d6573b6f5f0b2
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s not ideal that the version has to be hardcoded, but right now it’s
not recorded in any configuration accessible from the bootstrap outside
of a package set. If that changes in the future, this should be changed
to get `llvmVersion` from that source.
---
 pkgs/stdenv/darwin/default.nix | 65 +++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 28 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 13b2f8e25fef..34f02a35f33b 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -28,6 +28,7 @@ assert crossSystem == localSystem;
 let
   inherit (localSystem) system;
 
+  llvmVersion = "21"; # This needs to be updated when the default LLVM version is changed.
   sdkMajorVersion = lib.versions.major localSystem.darwinSdkVersion;
 
   commonImpureHostDeps = [
@@ -304,13 +305,15 @@ let
   disallowedPackages = prevStage: { inherit (prevStage) binutils-unwrapped curl; };
 
   # LLVM tools packages are staged separately (xclang, stage3) from LLVM libs (xclang).
-  llvmLibrariesPackages = prevStage: { inherit (prevStage.llvmPackages) compiler-rt libcxx; };
+  llvmLibrariesPackages = prevStage: {
+    inherit (prevStage."llvmPackages_${llvmVersion}") compiler-rt libcxx;
+  };
   llvmLibrariesDarwinDepsNoCC = prevStage: { inherit (prevStage.darwin) libcxx; };
   llvmLibrariesDeps = _: { };
 
   llvmToolsPackages = prevStage: {
-    inherit (prevStage.llvmPackages)
       clang-unwrapped
+    inherit (prevStage."llvmPackages_${llvmVersion}")
       libclang
       libllvm
       lld
@@ -378,8 +381,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         sigtool = null;
       };
 
-      llvmPackages = {
         clang-unwrapped = null;
+      "llvmPackages_${llvmVersion}" = {
         compiler-rt = null;
         libcxx = null;
         libllvm = null;
@@ -466,8 +469,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           }
         );
 
-        llvmPackages =
-          (super.llvmPackages.overrideScope (
+        "llvmPackages_${llvmVersion}" =
+          (super."llvmPackages_${llvmVersion}".overrideScope (
             selfLlvmPackages: _: {
               libclang = self.stdenv.mkDerivation {
                 name = "bootstrap-stage0-clang";
@@ -477,11 +480,19 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                   "lib"
                 ];
                 buildCommand = ''
-                  mkdir -p $out/lib
+                  mkdir -p $out
                   ln -s $out $lib
                   ln -s ${bootstrapTools}/bin       $out/bin
-                  ln -s ${bootstrapTools}/lib/clang $out/lib
                   ln -s ${bootstrapTools}/include   $out
+
+                  # The version of clang in the bootstrap tools may be different from the default, but that’s okay.
+                  # Symlink its resource-dir to the default version just to get past the first stage.
+                  if (( $(ls "$clangLib" | wc -l) > 1 )); then
+                    echo "Multiple LLVM versions were found at "$clangLib", but there must only be one used when building the stdenv." >&2
+                    exit 1
+                  fi
+                  mkdir -p $out/lib/clang
+                  ln -s ${bootstrapTools}/lib/clang/$(ls -1 ${bootstrapTools}/lib/clang) $out/lib/clang/${llvmVersion}
                 '';
                 passthru = {
                   isFromBootstrapFiles = true;
@@ -549,7 +560,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
             }
           ))
           // {
-            inherit (super.llvmPackages) override;
+            inherit (super."llvmPackages_${llvmVersion}") override;
           };
       };
 
@@ -677,12 +688,12 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           }
         );
 
-        llvmPackages =
-          (super.llvmPackages.overrideScope (
+        "llvmPackages_${llvmVersion}" =
+          (super."llvmPackages_${llvmVersion}".overrideScope (
             _: _: llvmToolsPackages prevStage // llvmLibrariesPackages prevStage
           ))
           // {
-            inherit (super.llvmPackages) override;
+            inherit (super."llvmPackages_${llvmVersion}") override;
           };
       };
 
@@ -833,17 +844,17 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               }
             );
 
-            llvmPackages =
-              (super.llvmPackages.overrideScope (
+            "llvmPackages_${llvmVersion}" =
+              (super."llvmPackages_${llvmVersion}".overrideScope (
                 _: _:
                 llvmToolsPackages prevStage
                 // llvmLibrariesPackages prevStage
                 // {
-                  inherit (prevStage.llvmPackages) clangNoCompilerRtWithLibc;
+                  inherit (prevStage."llvmPackages_${llvmVersion}") clangNoCompilerRtWithLibc;
                 }
               ))
               // {
-                inherit (super.llvmPackages) override;
+                inherit (super."llvmPackages_${llvmVersion}") override;
               };
           }
         ];
@@ -920,9 +931,11 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               }
             );
 
-            llvmPackages = (super.llvmPackages.overrideScope (_: _: llvmLibrariesPackages prevStage)) // {
-              inherit (super.llvmPackages) override;
-            };
+            "llvmPackages_${llvmVersion}" =
+              (super."llvmPackages_${llvmVersion}".overrideScope (_: _: llvmLibrariesPackages prevStage))
+              // {
+                inherit (super."llvmPackages_${llvmVersion}") override;
+              };
           }
         ];
 
@@ -993,8 +1006,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               }
             );
 
-            llvmPackages =
-              (super.llvmPackages.overrideScope (
                 _: _:
                 llvmToolsPackages prevStage
                 // llvmLibrariesPackages prevStage
@@ -1032,9 +1043,11 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                       ;
                   };
                 }
+            "llvmPackages_${llvmVersion}" =
+              (super."llvmPackages_${llvmVersion}".overrideScope (
               ))
               // {
-                inherit (super.llvmPackages) override;
+                inherit (super."llvmPackages_${llvmVersion}") override;
               };
           }
         ];
@@ -1079,7 +1092,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
     ];
 
     let
-      cc = prevStage.llvmPackages.clang;
+      cc = prevStage."llvmPackages_${llvmVersion}".clang;
     in
     {
       inherit config overlays;
@@ -1181,7 +1194,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
             libSystem
             locale
           ])
-          ++ (with prevStage.llvmPackages; [
+          ++ (with prevStage."llvmPackages_${llvmVersion}"; [
             bintools-unwrapped
             clang-unwrapped
             (lib.getLib clang-unwrapped)
@@ -1242,11 +1255,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
             # Since LLVM should be the same regardless of target platform, overlay it to avoid an unnecessary
             # rebuild when cross-compiling from Darwin to another platform using clang.
             {
-
-              "llvmPackages_${lib.versions.major prevStage.llvmPackages.release_version}" =
-                let
-                  llvmVersion = lib.versions.major prevStage.llvmPackages.release_version;
-                in
+              "llvmPackages_${llvmVersion}" =
                 (super."llvmPackages_${llvmVersion}".overrideScope (
                   _: _:
                   llvmToolsPackages prevStage
