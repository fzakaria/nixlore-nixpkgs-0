From: "Paolo" <paolo.donorio.demeo@bastion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cachix: 1.12.1 -> 1.14.0
Date: Wed, 11 Nov 2026 13:43:40 +0000
Message-ID: <586728.patch.c885655116ec@nixpkgs.nixlore.dev>
In-Reply-To: <586728@nixpkgs.nixlore.dev>
References: <586728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586728/commits/c885655116ec6dc18df84bc1db19839d2708daa0
X-GitHub-Login: paolo-donorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cachix/cachix/blob/v1.14.0/cachix/CHANGELOG.md

cachix-api needs openapi3 as a build dependency. The test suite spawns
the built cachix binary, so put it on PATH in preCheck.

Assisted-by: Claude Code (Sonnet 5.5)
---
 .../haskell-modules/configuration-common.nix  | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 794b80889a33..8dc7893db1b9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3404,26 +3404,36 @@ with haskellLib;
 # Manually maintained
 // (
   let
-    version = "1.12.1";
+    version = "1.14.0";
 
     src = pkgs.fetchFromGitHub {
       owner = "cachix";
       repo = "cachix";
       tag = "v${version}";
-      hash = "sha256-OUB6hPlFBB9FRdZgZXSye4lDOg+fbrqKe8ePv2IM7NY=";
+      hash = "sha256-Jby8fR/4VkuPd0bnq3DFK9D5IsfXnyCtW9fzH4F69xg=";
     };
   in
   {
-    cachix-api = overrideSrc {
-      inherit version;
-      src = src + "/cachix-api";
-    } super.cachix-api;
+    cachix-api = lib.pipe super.cachix-api [
+      (overrideSrc {
+        inherit version;
+        src = src + "/cachix-api";
+      })
+      (addBuildDepend self.openapi3)
+    ];
 
     cachix = lib.pipe super.cachix [
       (overrideSrc {
         inherit version;
         src = src + "/cachix";
       })
+      # The test suite spawns the built cachix binary.
+      (overrideCabal (drv: {
+        preCheck = ''
+          export PATH="$PWD/dist/build/cachix:$PATH"
+        ''
+        + (drv.preCheck or "");
+      }))
       (
         drv:
         drv.override {
