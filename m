From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] haskellPackages.{basement,memory}: make i686 patches unconditional
Date: Thu, 31 Jul 2025 10:48:31 +0000
Message-ID: <429810.patch.26ed035905b5@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/26ed035905b57dece2c0829a667569e01540289c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For basement we remain a bit cautious since the patch reportedly breaks
x86_64, though this is not super important to us anymore.
---
 .../haskell-modules/configuration-common.nix          | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6be7e01d2004..7ad4f26b778f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -484,12 +484,11 @@ with haskellLib;
   jpeg-turbo = dontCheck super.jpeg-turbo;
   JuicyPixels-jpeg-turbo = dontCheck super.JuicyPixels-jpeg-turbo;
 
-  # Fixes compilation for basement on i686 for GHC >= 9.4
+  # Fixes compilation for basement on i686
   # https://github.com/haskell-foundation/foundation/pull/573
-  # Patch would not work for GHC >= 9.2 where it breaks compilation on x86_64
+  # Don't apply patch for GHC == 9.2.* on 64bit where it breaks compilation:
   # https://github.com/haskell-foundation/foundation/pull/573#issuecomment-1669468867
-  # TODO(@sternenseemann): make unconditional
-  basement = appendPatches (lib.optionals pkgs.stdenv.hostPlatform.is32bit [
+  basement = appendPatches (lib.optionals (pkgs.stdenv.hostPlatform.is32bit || lib.versions.majorMinor self.ghc.version != "9.2") [
     (fetchpatch {
       name = "basement-i686-ghc-9.4.patch";
       url = "https://github.com/haskell-foundation/foundation/pull/573/commits/38be2c93acb6f459d24ed6c626981c35ccf44095.patch";
@@ -500,13 +499,13 @@ with haskellLib;
 
   # Fixes compilation of memory with GHC >= 9.4 on 32bit platforms
   # https://github.com/vincenthz/hs-memory/pull/99
-  memory = appendPatches (lib.optionals pkgs.stdenv.hostPlatform.is32bit [
+  memory = appendPatches [
     (fetchpatch {
       name = "memory-i686-ghc-9.4.patch";
       url = "https://github.com/vincenthz/hs-memory/pull/99/commits/2738929ce15b4c8704bbbac24a08539b5d4bf30e.patch";
       sha256 = "196rj83iq2k249132xsyhbbl81qi1j23h9pa6mmk6zvxpcf63yfw";
     })
-  ]) super.memory;
+  ] super.memory;
 
   # Depends on outdated deps hedgehog < 1.4, doctest < 0.12 for tests
   # As well as deepseq < 1.5 (so it forbids GHC 9.8)
