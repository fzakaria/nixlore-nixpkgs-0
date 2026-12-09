From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chromium: unbreak M159 by using `rust_1_100`
Date: Wed, 09 Dec 2026 00:22:48 +0000
Message-ID: <599647.patch.980bac6b76b9@nixpkgs.nixlore.dev>
In-Reply-To: <599647@nixpkgs.nixlore.dev>
References: <599647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599647/commits/980bac6b76b994ac9639ecb50218eabbb5d5a907
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: build failure is specific to 26.05
---
 .../networking/browsers/chromium/default.nix  | 84 +++++++++++--------
 1 file changed, 50 insertions(+), 34 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 635f924d1ba7..a2c13cc686cd 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -23,6 +23,7 @@
   libkrb5,
   widevine-cdm,
   rustPackages_1_98,
+  rustPackages_1_100,
 
   # package customization
   # Note: enable* flags should not require full rebuilds (i.e. only affect the wrapper)
@@ -39,6 +40,40 @@
 }:
 
 let
+  # Copy of typescript_7 (typescript-go) from unstable
+  # to include https://github.com/NixOS/nixpkgs/pull/559777
+  typescript = buildPackages.buildGoModule (finalAttrs: {
+    pname = "typescript";
+    version = "7.0.2";
+
+    src = buildPackages.fetchFromGitHub {
+      owner = "microsoft";
+      repo = "typescript";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-j1AY4sf/Jb6uwOah35lrYooc7BnSeaZ2NO6Fx1zMj60=";
+    };
+
+    modRoot = "tsc";
+
+    vendorHash = "sha256-q6dMb2ab4uZ3GTrcA7v2JzfmOM+ZzBcJN6gKOpLfM/k=";
+
+    tags = [ "noembed" ];
+
+    ldflags = [ "-s" ];
+
+    subPackages = [ "cmd/tsgo" ];
+
+    postInstall = ''
+      lib_dir="$out/lib/${finalAttrs.pname}"
+      mkdir -p "$lib_dir"
+      cp -r internal/bundled/libs/. "$lib_dir"
+
+      mv "$out/bin/tsgo" "$lib_dir/tsc"
+
+      ln -s "$lib_dir/tsc" "$out/bin/tsc"
+    '';
+  });
+
   stdenv = pkgs.rustc.llvmPackages.stdenv;
 
   # Helper functions for changes that depend on specific versions:
@@ -71,46 +106,27 @@ let
             cargo
             rustfmt
             ;
-
-          # Copy of typescript_7 (typescript-go) from unstable
-          # to include https://github.com/NixOS/nixpkgs/pull/559777
-          typescript = buildPackages.buildGoModule (finalAttrs: {
-            pname = "typescript";
-            version = "7.0.2";
-
-            src = buildPackages.fetchFromGitHub {
-              owner = "microsoft";
-              repo = "typescript";
-              tag = "v${finalAttrs.version}";
-              hash = "sha256-j1AY4sf/Jb6uwOah35lrYooc7BnSeaZ2NO6Fx1zMj60=";
-            };
-
-            modRoot = "tsc";
-
-            vendorHash = "sha256-q6dMb2ab4uZ3GTrcA7v2JzfmOM+ZzBcJN6gKOpLfM/k=";
-
-            tags = [ "noembed" ];
-
-            ldflags = [ "-s" ];
-
-            subPackages = [ "cmd/tsgo" ];
-
-            postInstall = ''
-              lib_dir="$out/lib/${finalAttrs.pname}"
-              mkdir -p "$lib_dir"
-              cp -r internal/bundled/libs/. "$lib_dir"
-
-              mv "$out/bin/tsgo" "$lib_dir/tsc"
-
-              ln -s "$lib_dir/tsc" "$out/bin/tsc"
-            '';
-          });
+          inherit typescript;
         };
         pkgsBuildBuild = pkgsBuildBuild // {
           inherit (pkgsBuildBuild.rustPackages_1_98) rustc;
         };
         inherit (rustPackages_1_98) cargo rustPlatform;
       }
+      // lib.optionalAttrs (lib.versionAtLeast upstream-info.version "159") {
+        buildPackages = buildPackages // {
+          inherit (buildPackages.rustPackages_1_100)
+            rustc
+            cargo
+            rustfmt
+            ;
+          inherit typescript;
+        };
+        pkgsBuildBuild = pkgsBuildBuild // {
+          inherit (pkgsBuildBuild.rustPackages_1_100) rustc;
+        };
+        inherit (rustPackages_1_100) cargo rustPlatform;
+      }
     );
 
     browser = callPackage ./browser.nix {
