From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskellPackages.bindings-directfb: drop
Date: Sat, 06 Dec 2025 15:35:42 +0000
Message-ID: <468452.patch.6c9bf72f74b5@nixpkgs.nixlore.dev>
In-Reply-To: <468452@nixpkgs.nixlore.dev>
References: <468452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468452/commits/6c9bf72f74b5bb8523c8a8a316966ec30cf3c6ca
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml       |  1 -
 .../haskell-modules/hackage-packages.nix      | 24 -------------------
 2 files changed, 25 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 8fa57f8401d9..f4d8e9979fad 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -674,7 +674,6 @@ package-maintainers:
 unsupported-platforms:
   Allure:                                       [ platforms.darwin ]
   bdcs-api:                                     [ platforms.darwin ]
-  bindings-directfb:                            [ platforms.darwin ]
   bindings-sane:                                [ platforms.darwin ]
   bustle:                                       [ platforms.darwin ] # uses glibc-specific ptsname_r
   bytelog:                                      [ platforms.darwin ] # due to posix-api
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 64d8e83a797e..54ccb343ffb5 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -104832,30 +104832,6 @@ self: {
     }
   ) { dc1394 = null; };
 
-  bindings-directfb = callPackage (
-    {
-      mkDerivation,
-      base,
-      bindings-DSL,
-      bindings-posix,
-      directfb,
-    }:
-    mkDerivation {
-      pname = "bindings-directfb";
-      version = "0.1";
-      sha256 = "0mmba1h9in9xh590nmr1vb5ccqng3nwdc4q0b9d67v22cmc7fhpp";
-      libraryHaskellDepends = [
-        base
-        bindings-DSL
-        bindings-posix
-      ];
-      libraryPkgconfigDepends = [ directfb ];
-      description = "Low level bindings to DirectFB";
-      license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.darwin;
-    }
-  ) { inherit (pkgs) directfb; };
-
   bindings-eskit = callPackage (
     {
       mkDerivation,
