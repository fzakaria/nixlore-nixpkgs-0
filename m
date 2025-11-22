From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] stdenv/darwin: clean up LLVM overrides at the end
Date: Sat, 22 Nov 2025 01:41:13 +0000
Message-ID: <463900.patch.ecf7a3e955e8@nixpkgs.nixlore.dev>
In-Reply-To: <463900@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900/commits/ecf7a3e955e864292251f143e3a6815fdb8942a8
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change allows `overrideScope` to work correctly outside of the
bootstrap. Packages have to be overriden manually with the final
`libllvm` to make sure any overrides to `libllvm` are picked up. The
workaround is being dropped because rebuilds are expected.

Note that the top-level `clang` is being dropped because it is an alias
for `llvmPackages.clang`. Not overlaying it preserves the expected
behavior if someone overlays `llvmPackages.clang` in their config (which
is that the top-level one will be the same derivation as the overlay).
---
 pkgs/stdenv/darwin/default.nix | 55 ++++++++++++++++------------------
 1 file changed, 26 insertions(+), 29 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index a693cec5b7c2..ad2667247d65 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -1244,23 +1244,37 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
             }
             # These have to be dropped from the overlay when cross-compiling. Wrappers are obviously target-specific.
             # darwin.binutils is not yet ready to be target-independent.
-            (
-              lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) (bintoolsPackages prevStage)
-              // {
-                inherit (prevStage.llvmPackages) clang;
-              }
-            )
-            # Since LLVM should be the same regardless of target platform, overlay it to avoid an unnecessary
-            # rebuild when cross-compiling from Darwin to another platform using clang.
+            (lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) (bintoolsPackages prevStage))
             {
               "llvmPackages_${llvmVersion}" =
                 (super."llvmPackages_${llvmVersion}".overrideScope (
-                  _: _:
-                  llvmToolsPackages prevStage
-                  // llvmLibrariesPackages prevStage
+                  finalLLVM: _:
+                  # These are defined explicitly to make sure that overriding their dependencies using `overrideScope`
+                  # still works. `llvmPackages.libcxx` is not included because it’s not part of the Darwin stdenv.
+                  {
+                    inherit (prevStage."llvmPackages_${llvmVersion}") libllvm;
+                    libclang = prevStage."llvmPackages_${llvmVersion}".libclang.override {
+                      inherit (finalLLVM) libllvm;
+                    };
+                    lld = prevStage."llvmPackages_${llvmVersion}".lld.override {
+                      inherit (finalLLVM) libllvm;
+                    };
+                  }
+                  # Avoid using the llvm-manpages package from the bootstrap, which won’t build due to needing curl.
                   // {
                     inherit (super."llvmPackages_${llvmVersion}") llvm-manpages;
                   }
+                  // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) {
+                    # Make sure the following are all the same in the local == target case:
+                    # - clang
+                    # - llvmPackages.stdenv.cc
+                    # - llvmPackages.systemLibcxxClang.
+                    # - llvmPackages.clang
+                    # - stdenv.cc
+                    systemLibcxxClang = prevStage."llvmPackages_${llvmVersion}".systemLibcxxClang.override {
+                      cc = finalLLVM.clang-unwrapped;
+                    };
+                  }
                 ))
                 // {
                   inherit (super."llvmPackages_${llvmVersion}") override;
@@ -1297,24 +1311,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
     assert prevStage.libiconv == prevStage.darwin.libiconv;
 
     {
-      inherit (prevStage) config overlays;
-      # This should be done in the `overrideScope` above, but it causes rebuilds.
-      # TODO: Move it there once https://github.com/NixOS/nixpkgs/pull/445668 is merged.
-      stdenv = prevStage.stdenv // {
-        overrides =
-          self: super:
-          (prevStage.stdenv.overrides self super)
-          // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) (
-            let
-              llvmVersion = lib.versions.major prevStage.llvmPackages.release_version;
-            in
-            {
-              "llvmPackages_${llvmVersion}" = prevStage."llvmPackages_${llvmVersion}" // {
-                inherit (prevStage) clang;
-              };
-            }
-          );
-      };
+      inherit (prevStage) config overlays stdenv;
     }
   )
 ]
