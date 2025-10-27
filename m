From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pkgs/stdenv/darwin: make llvmPackages.override compose with overrideScope usage
Date: Mon, 27 Oct 2025 05:04:56 +0000
Message-ID: <456086.patch.ddae1c5f2384@nixpkgs.nixlore.dev>
In-Reply-To: <456086@nixpkgs.nixlore.dev>
References: <456086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456086/commits/ddae1c5f2384c7acdaa3af5d0803318744d61506
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 57 ++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 27 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index f7c5262acc98..672b2692e27d 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -44,6 +44,19 @@ let
   # Dependencies in dependency sets should be mutually exclusive.
   mergeDisjointAttrs = lib.foldl' lib.attrsets.unionOfDisjoint { };
 
+  # Temporary way to overrideScope llvmPackages while preserving a .override that composes
+  # TODO: Remove after https://github.com/NixOS/nixpkgs/issues/447012 is resolved
+  overrideLlvmPackages =
+    self: super: override:
+    let
+      base = super.llvmPackages;
+      overridden = base.overrideScope override;
+      newOverride = lib.mirrorFunctionArgs base.override (
+        args: (base.override args).overrideScope override
+      );
+    in
+    overridden // { override = newOverride; };
+
   commonPreHook = ''
     export NIX_ENFORCE_NO_NATIVE=''${NIX_ENFORCE_NO_NATIVE-1}
     export NIX_ENFORCE_PURITY=''${NIX_ENFORCE_PURITY-1}
@@ -466,8 +479,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           }
         );
 
-        llvmPackages =
-          (super.llvmPackages.overrideScope (
+        llvmPackages = (
+          overrideLlvmPackages self super (
             selfLlvmPackages: _: {
               libclang = self.stdenv.mkDerivation {
                 name = "bootstrap-stage0-clang";
@@ -547,10 +560,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                 };
               };
             }
-          ))
-          // {
-            inherit (super.llvmPackages) override;
-          };
+          )
+        );
       };
 
       extraPreHook = ''
@@ -675,13 +686,11 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           }
         );
 
-        llvmPackages =
-          (super.llvmPackages.overrideScope (
+        llvmPackages = (
+          overrideLlvmPackages self super (
             _: _: llvmToolsPackages prevStage // llvmLibrariesPackages prevStage
-          ))
-          // {
-            inherit (super.llvmPackages) override;
-          };
+          )
+        );
       };
 
       extraNativeBuildInputs = lib.optionals localSystem.isAarch64 [
@@ -827,18 +836,16 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               }
             );
 
-            llvmPackages =
-              (super.llvmPackages.overrideScope (
+            llvmPackages = (
+              overrideLlvmPackages self super (
                 _: _:
                 llvmToolsPackages prevStage
                 // llvmLibrariesPackages prevStage
                 // {
                   inherit (prevStage.llvmPackages) clangNoCompilerRtWithLibc;
                 }
-              ))
-              // {
-                inherit (super.llvmPackages) override;
-              };
+              )
+            );
           }
         ];
 
@@ -913,9 +920,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               }
             );
 
-            llvmPackages = (super.llvmPackages.overrideScope (_: _: llvmLibrariesPackages prevStage)) // {
-              inherit (super.llvmPackages) override;
-            };
+            llvmPackages = (overrideLlvmPackages self super (_: _: llvmLibrariesPackages prevStage));
           }
         ];
 
@@ -985,8 +990,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               }
             );
 
-            llvmPackages =
-              (super.llvmPackages.overrideScope (
+            llvmPackages = (
+              overrideLlvmPackages self super (
                 _: _:
                 llvmToolsPackages prevStage
                 // llvmLibrariesPackages prevStage
@@ -1024,10 +1029,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                       ;
                   };
                 }
-              ))
-              // {
-                inherit (super.llvmPackages) override;
-              };
+              )
+            );
           }
         ];
 
