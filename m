From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libdevil: drop
Date: Wed, 17 Sep 2025 18:11:01 +0000
Message-ID: <443479.c3304068906@nixpkgs.nixlore.dev>
In-Reply-To: <443479@nixpkgs.nixlore.dev>
References: <443479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443479#issuecomment-3304068906
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference, arbitrary edits to `hackage-packages.nix` are not necessary in such cases. `hackage2nix` generates dependencies on `pkgs` based on a package list obtained via evaluation. Consequently, it will recognize that `libdevil` has been removed. If you had just executed `regenerate-hackage-packages.sh` on this PR, it would have generated the following diff:

```diff
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 7dee0b5eb04b..fafa8f4822db 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -7425,7 +7425,7 @@ self: {
       license = lib.licenses.bsd3;
       badPlatforms = lib.platforms.darwin;
     }
-  ) { inherit (pkgs) libdevil; };
+  ) { libdevil = null; };
 
   "Color" = callPackage (
     {
@@ -245522,7 +245522,7 @@ self: {
       license = lib.licenses.lgpl3Only;
       hydraPlatforms = lib.platforms.none;
     }
-  ) { inherit (pkgs) libdevil; };
+  ) { libdevil = null; };
 
   "friday-juicypixels" = callPackage (
     {
@@ -548904,7 +548904,7 @@ self: {
       license = lib.licenses.bsd3;
       hydraPlatforms = lib.platforms.none;
     }
-  ) { inherit (pkgs) libdevil; };
+  ) { libdevil = null; };
 
   "pvector" = callPackage (
     {
@@ -569801,7 +569801,7 @@ self: {
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
-  ) { inherit (pkgs) libdevil; };
+  ) { libdevil = null; };
 
   "repa-eval" = callPackage (
     { mkDerivation, base }:
@@ -737101,7 +737101,7 @@ self: {
       license = lib.licenses.mit;
       hydraPlatforms = lib.platforms.none;
     }
-  ) { inherit (pkgs) libdevil; };
+  ) { libdevil = null; };
 
   "yasi" = callPackage (
     {
```
