From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: regenerate package set, keep lua on lua5_4
Date: Mon, 26 Oct 2026 11:26:57 +0000
Message-ID: <579182.patch.d9860dce9e8b@nixpkgs.nixlore.dev>
In-Reply-To: <579182@nixpkgs.nixlore.dev>
References: <579182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579182/commits/d9860dce9e8b96f9f65e839eaaf378b7b2d88afe
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since a3c536668c0d made `lua` an alias, regeneration emits `lua = null`,
which breaks haskellPackages.lua and with it hslua and pandoc.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/haskell-modules/configuration-nix.nix | 4 ++++
 pkgs/development/haskell-modules/hackage-packages.nix  | 6 +++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index d50488e682f6..f459a4a33cfd 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -388,6 +388,10 @@ builtins.intersectAttrs super {
   # Foreign dependency name clashes with another Haskell package.
   libarchive-conduit = super.libarchive-conduit.override { archive = pkgs.libarchive; };
 
+  # 2026-10-26: `lua` is an alias, which hackage2nix does not see, so
+  # cabal2nix's substitution of lua5_4 for it does not apply.
+  lua = super.lua.override { lua = pkgs.lua5_4; };
+
   # Heist's test suite requires system pandoc
   heist = addTestToolDepend pkgs.pandoc super.heist;
 
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d0e491381d09..ae3ac26047c1 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -450923,7 +450923,7 @@ self: {
     {
       mkDerivation,
       base,
-      lua5_4,
+      lua,
       tasty,
       tasty-hunit,
     }:
@@ -450936,7 +450936,7 @@ self: {
         "-f-use-pkgconfig"
       ];
       libraryHaskellDepends = [ base ];
-      librarySystemDepends = [ lua5_4 ];
+      librarySystemDepends = [ lua ];
       testHaskellDepends = [
         base
         tasty
@@ -450945,7 +450945,7 @@ self: {
       description = "Lua, an embeddable scripting language";
       license = lib.meta.getLicenseFromSpdxId "MIT";
     }
-  ) { inherit (pkgs) lua5_4; };
+  ) { lua = null; };
 
   lua-arbitrary = callPackage (
     {
