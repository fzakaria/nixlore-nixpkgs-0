From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.packages.ghc9{4,6}.semaphore-compat: 1.0.0 -> 2.0.0
Date: Tue, 09 Jun 2026 11:55:53 +0000
Message-ID: <529900.patch.8cc9c34bcb80@nixpkgs.nixlore.dev>
In-Reply-To: <529900@nixpkgs.nixlore.dev>
References: <529900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529900/commits/8cc9c34bcb80baec453ec35c0b8b3ca601234125
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches GHC 9.12.5.
---
 .../configuration-ghc-9.0.x.nix               |  2 +-
 .../configuration-ghc-9.4.x.nix               |  2 +-
 .../configuration-ghc-9.6.x.nix               |  2 +-
 .../configuration-hackage2nix/main.yaml       |  1 -
 .../haskell-modules/hackage-packages.nix      | 24 -------------------
 5 files changed, 3 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index 45996a0a113a..1fffe94c2a2c 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -41,7 +41,7 @@ self: super: {
   # core pkgs on later GHCs that we can reasonably provide a stub
   # or Hackage released version for (though they may not build).
   Cabal-syntax = self.Cabal-syntax_3_6_0_0;
-  semaphore-compat = self.semaphore-compat_1_0_0;
+  semaphore-compat = self.semaphore-compat_2_0_0;
   os-string = self.os-string_2_0_10;
   file-io = self.file-io_0_2_0;
   # Would need 2.25.*, but let's not bother
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 0a1d52473861..41787dccc592 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -53,7 +53,7 @@ self: super: {
   Win32 = null;
 
   # Becomes a core package in GHC >= 9.8
-  semaphore-compat = doDistribute self.semaphore-compat_1_0_0;
+  semaphore-compat = doDistribute self.semaphore-compat_2_0_0;
 
   # Becomes a core package in GHC >= 9.10
   os-string = doDistribute self.os-string_2_0_10;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 7d56435c7420..5d8030473fd9 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -64,7 +64,7 @@ in
   iserv-proxy = addBuildDepend self.libiserv super.iserv-proxy;
 
   # Becomes a core package in GHC >= 9.8
-  semaphore-compat = doDistribute self.semaphore-compat_1_0_0;
+  semaphore-compat = doDistribute self.semaphore-compat_2_0_0;
 
   # Becomes a core package in GHC >= 9.10
   os-string = doDistribute self.os-string_2_0_10;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index a4b229335713..382ccdca7b4b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -119,7 +119,6 @@ extra-packages:
   - ormolu == 0.7.4.0                   # 2023-09-21: for ghc-lib-parser 9.8 compat
   - path == 0.9.5                       # 2025-09-21: Pin for hls on ghc 9.4
   - postgresql-binary < 0.14            # 2025-01-19: Needed for building postgrest
-  - semaphore-compat == 1.0.*           # 2026-05-27: Match GHC 9.2 / Stackage Nightly
   - shake-cabal < 0.2.2.3               # 2023-07-01: last version to support Cabal 3.6.*
   - ShellCheck == 0.10.0                # 2026-05-30: pinned by haskell-ci
   - simple-get-opt < 0.5                # 2025-05-01: for crux-0.7.2
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 8b0e57b03634..f6cbb94c1dcc 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -609698,30 +609698,6 @@ self: {
     }
   ) { };
 
-  semaphore-compat_1_0_0 = callPackage (
-    {
-      mkDerivation,
-      base,
-      exceptions,
-      unix,
-    }:
-    mkDerivation {
-      pname = "semaphore-compat";
-      version = "1.0.0";
-      sha256 = "1qnrdqayrdazmsflh37p1igd25nh1cfgn4k1v3jwwb0w0amnyvhw";
-      revision = "4";
-      editedCabalFile = "1sgk940k24ig1r50ycz4w79591hqjys4sdmfifgsr6zcq3183zrd";
-      libraryHaskellDepends = [
-        base
-        exceptions
-        unix
-      ];
-      description = "Cross-platform abstraction for system semaphores";
-      license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-    }
-  ) { };
-
   semaphore-compat_2_0_0 = callPackage (
     {
       mkDerivation,
