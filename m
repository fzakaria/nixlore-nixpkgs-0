From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Thu, 23 Oct 2025 01:54:00 +0000
Message-ID: <445668.rc2453728239@nixpkgs.nixlore.dev>
In-Reply-To: <445668.rc2374294779@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.rc2374294779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2453728239
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1240,22 +1246,19 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
> -                    # into the bootstrap. This means that there are no man pages in darwin.binutils, but they are still
> -                    # available from llvm-manpages, ld64, and cctools.
> -                    // {
> -                      inherit (super."llvmPackages_${llvmVersion}") llvm-manpages;
> -                    }
> -                    // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) {
> -                      inherit (prevStage.llvmPackages) clang;
> -                    }

I think I have a real solution. This results in no differences for php and for casadi.

```diff
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index dc8ac58328..f7c5262acc 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -1245,9 +1245,6 @@
                   // {
                     inherit (super."llvmPackages_${llvmVersion}") llvm-manpages;
                   }
-                  // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) {
-                    inherit (prevStage.llvmPackages) systemLibcxxClang;
-                  }
                 ))
                 // {
                   inherit (super."llvmPackages_${llvmVersion}") override;
@@ -1284,7 +1281,24 @@
     assert prevStage.libiconv == prevStage.darwin.libiconv;
 
     {
-      inherit (prevStage) config overlays stdenv;
+      inherit (prevStage) config overlays;
+      # This should be done in the `overrideScope` above, but it causes rebuilds.
+      # TODO: Move it there once https://github.com/NixOS/nixpkgs/pull/445668 is merged.
+      stdenv = prevStage.stdenv // {
+        overrides =
+          self: super:
+          (prevStage.stdenv.overrides self super)
+          // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) (
+            let
+              llvmVersion = lib.versions.major prevStage.llvmPackages.release_version;
+            in
+            {
+              "llvmPackages_${llvmVersion}" = prevStage."llvmPackages_${llvmVersion}" // {
+                inherit (prevStage) clang;
+              };
+            }
+          );
+      };
     }
   )
 ]
```
