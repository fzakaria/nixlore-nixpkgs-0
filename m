From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chromium: unbreak M159 by using `rust_1_100`
Date: Wed, 09 Dec 2026 00:22:48 +0000
Message-ID: <599647.patch.7185da9adef9@nixpkgs.nixlore.dev>
In-Reply-To: <599647@nixpkgs.nixlore.dev>
References: <599647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599647/commits/7185da9adef940d3751f6bc3433bd7ab14d8b60f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: build failure is specific to 26.05
---
 .../networking/browsers/chromium/default.nix       | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 635f924d1ba7..c8a8b6e9376c 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -23,6 +23,7 @@
   libkrb5,
   widevine-cdm,
   rustPackages_1_98,
+  rustPackages_1_100,
 
   # package customization
   # Note: enable* flags should not require full rebuilds (i.e. only affect the wrapper)
@@ -111,6 +112,19 @@ let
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
+        };
+        pkgsBuildBuild = pkgsBuildBuild // {
+          inherit (pkgsBuildBuild.rustPackages_1_100) rustc;
+        };
+        inherit (rustPackages_1_100) cargo rustPlatform;
+      }
     );
 
     browser = callPackage ./browser.nix {
