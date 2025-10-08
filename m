From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] haskellPackages: reflect removal of pkgs.webkitgtk_4_0
Date: Wed, 08 Oct 2025 20:46:21 +0000
Message-ID: <450065.patch.659b40e38778@nixpkgs.nixlore.dev>
In-Reply-To: <450065@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065/commits/659b40e3877878d06244999db7e53bb678a61e7f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hackage2nix can't run if there are unrecoverable errors while generating
the nixpkgs package Nix. To create this change, I temporarily added
webkitgtk_4_0 = null to all-packages.nix to solve those errors. Then
running ./maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast
effects the desired change.

See also https://github.com/NixOS/cabal2nix/pull/674.
---
 pkgs/development/haskell-modules/hackage-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 258b2c2343f9..63160da06f2b 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -265218,7 +265218,7 @@ self: {
       license = lib.licenses.lgpl21Only;
       hydraPlatforms = lib.platforms.none;
     }
-  ) { inherit (pkgs) webkitgtk_4_0; };
+  ) { webkitgtk_4_0 = null; };
 
   gi-javascriptcore6 = callPackage (
     {
@@ -266170,7 +266170,7 @@ self: {
       badPlatforms = lib.platforms.darwin;
       hydraPlatforms = lib.platforms.none;
     }
-  ) { inherit (pkgs) webkitgtk_4_0; };
+  ) { webkitgtk_4_0 = null; };
 
   gi-webkit2webextension = callPackage (
     {
@@ -266230,7 +266230,7 @@ self: {
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
-  ) { inherit (pkgs) webkitgtk_4_0; };
+  ) { webkitgtk_4_0 = null; };
 
   gi-webkitwebprocessextension = callPackage (
     {
@@ -672192,7 +672192,7 @@ self: {
       )
       {
         inherit (pkgs) gtk3;
-        inherit (pkgs) webkitgtk_4_0;
+        webkitgtk_4_0 = null;
       };
 
   tibetan-utils = callPackage (
@@ -719613,7 +719613,7 @@ self: {
       badPlatforms = lib.platforms.darwin;
       hydraPlatforms = lib.platforms.none;
     }
-  ) { inherit (pkgs) webkitgtk_4_0; };
+  ) { webkitgtk_4_0 = null; };
 
   webkitgtk3 = callPackage (
     {
