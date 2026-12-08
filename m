From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.git-annex: use the Memory flag instead of the crypton 1.1 patch
Date: Tue, 08 Dec 2026 14:46:57 +0000
Message-ID: <599365.patch.bffb85719c76@nixpkgs.nixlore.dev>
In-Reply-To: <599365@nixpkgs.nixlore.dev>
References: <599365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599365/commits/bffb85719c763d657c8cce25e878fa53c0ff9490
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-common.nix  |  4 +-
 .../patches/git-annex-crypton-1.1.patch       | 64 -------------------
 2 files changed, 2 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/patches/git-annex-crypton-1.1.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e571be7ac44f..ef6b468cb79b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -767,8 +767,6 @@ with haskellLib;
             # TODO(@sternenseemann): submit upstreamable patch resolving this
             # (this should be possible by also taking PREFIX into account).
             ./patches/git-annex-no-usr-prefix.patch
-            # Allow building with crypton >= 1.1 until upstream adds support
-            ./patches/git-annex-crypton-1.1.patch
           ];
 
           postPatch = ''
@@ -777,6 +775,8 @@ with haskellLib;
                              'InstallDesktopFile git-annex'
           '';
         }))
+        (disableCabalFlag "Memory")
+        (addBuildDepend self.ram)
       ];
 
   # Fix test trying to access /home directory
diff --git a/pkgs/development/haskell-modules/patches/git-annex-crypton-1.1.patch b/pkgs/development/haskell-modules/patches/git-annex-crypton-1.1.patch
deleted file mode 100644
index 60c326df21f7..000000000000
--- a/pkgs/development/haskell-modules/patches/git-annex-crypton-1.1.patch
+++ /dev/null
@@ -1,64 +0,0 @@
-From 7ec76d40250b1762f28adf34c38ece382bf52340 Mon Sep 17 00:00:00 2001
-From: sterni <sternenseemann@systemli.org>
-Date: Thu, 10 Sep 2026 12:18:13 +0200
-Subject: [PATCH] Use ram when interacting with crypton (>= 1.1)
-
-This is a very simple patch for use in Nixpkgs which ships crypton >= 1.1
-and thus requires packages to use ram over memory when interacting with
-crypton. It makes no effort to preserve compat with older versions of
-crypton nor tries to eliminate the dependency on memory for simplicity's
-sake.
-
-Joey Hess plans to add support for crypton >= 1.1 soon, but is waiting
-on fixes in other dependencies so it can actually be used with unmodified
-Hackage dependencies. Since we've already patched those issues, we
-can implement this stop gap solution.
----
- Annex/Balanced.hs       | 2 +-
- Utility/Hash/Crypton.hs | 2 +-
- git-annex.cabal         | 3 ++-
- 3 files changed, 4 insertions(+), 3 deletions(-)
-
-diff --git a/Annex/Balanced.hs b/Annex/Balanced.hs
-index 9005440ad6..5c085ea186 100644
---- a/Annex/Balanced.hs
-+++ b/Annex/Balanced.hs
-@@ -17,7 +17,7 @@ import Data.Maybe
- import qualified Data.List as L
- import Data.Bits (shiftL)
- import qualified Data.Set as S
--import qualified "memory" Data.ByteArray as BA
-+import qualified "ram" Data.ByteArray as BA
- 
- -- The Int is how many UUIDs to pick.
- type BalancedPicker = S.Set UUID -> Key -> Int -> [UUID]
-diff --git a/Utility/Hash/Crypton.hs b/Utility/Hash/Crypton.hs
-index 4d290d0150..07e5351cfa 100644
---- a/Utility/Hash/Crypton.hs
-+++ b/Utility/Hash/Crypton.hs
-@@ -69,7 +69,7 @@ module Utility.Hash.Crypton (
- import qualified Data.ByteString as S
- import qualified Data.ByteString.Lazy as L
- import Data.IORef
--import qualified "memory" Data.ByteArray as BA
-+import qualified "ram" Data.ByteArray as BA
- import "crypton" Crypto.Hash
- 
- import Utility.Hash.Types
-diff --git a/git-annex.cabal b/git-annex.cabal
-index 270541a008..c649a50972 100644
---- a/git-annex.cabal
-+++ b/git-annex.cabal
-@@ -289,7 +289,8 @@ Executable git-annex
-    servant-client-core,
-    warp (>= 3.2.8),
-    warp-tls (>= 3.2.2),
--   crypton,
-+   crypton (>= 1.1),
-+   ram,
-    crypton-connection (>= 0.4.3),
-    crypton-x509-store,
-    tls,
--- 
-2.55.0
-
