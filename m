From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-annex: repair build
Date: Thu, 10 Sep 2026 10:31:03 +0000
Message-ID: <561874.patch.0b8ba6744db7@nixpkgs.nixlore.dev>
In-Reply-To: <561874@nixpkgs.nixlore.dev>
References: <561874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561874/commits/0b8ba6744db731dc9aa90876af119aa952375065
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update sha256 hash for latest release
- Pin magic to <= 1.1 as requested by upstream (API changes in 2.0 are
  quite big including fixes for concurrency issues in 1.1 that git-annex
  works around downstream).
- Add patch that uses ram over memory where necessary to support
  crypton >= 1.1 until upstream adds support (planned).
---
 .../haskell-modules/configuration-common.nix  | 76 +++++++++++--------
 .../configuration-hackage2nix/main.yaml       |  1 +
 .../haskell-modules/hackage-packages.nix      | 18 +++++
 .../patches/git-annex-crypton-1.1.patch       | 64 ++++++++++++++++
 4 files changed, 127 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/git-annex-crypton-1.1.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6844763bb8ee..3ee2d9e09e54 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -694,41 +694,53 @@ with haskellLib;
   # Requires file-io >= 0.2 if using OsPath flag which is incompatible with the directory
   # version shipped with GHC 9.12 and 9.14, so we're sticking with filepath-bytestring for now.
   # TODO(@sternenseemann): look into restoring compat for file-io < 0.2 or upgrade to file-io
-  git-annex = lib.pipe (super.git-annex.override { file-io = self.filepath-bytestring; }) [
-    (overrideCabal (drv: {
-      # Hackage tarball only includes what is supported by `cabal install git-annex`,
-      # but we want e.g. completions as well. See
-      # https://web.archive.org/web/20160724083703/https://git-annex.branchable.com/bugs/bash_completion_file_is_missing_in_the_6.20160527_tarball_on_hackage/
-      # or git-annex @ 3571b077a1244330cc736181ee04b4d258a78476 doc/bugs/bash_completion_file_is_missing*
-      src = pkgs.fetchgit {
-        name = "git-annex-${super.git-annex.version}-src";
-        url = "git://git-annex.branchable.com/";
-        tag = super.git-annex.version;
-        sha256 = "sha256-Ih5Ct8G54p2FddxJEBl2JL5H/U35iNvy5oKN0CA0q0w=";
-        # delete android and Android directories which cause issues on
-        # darwin (case insensitive directory). Since we don't need them
-        # during the build process, we can delete it to prevent a hash
-        # mismatch on darwin.
-        postFetch = ''
-          rm -r $out/doc/?ndroid*
-        '';
-      };
+  git-annex =
+    lib.pipe
+      (super.git-annex.override {
+        file-io = self.filepath-bytestring;
+        # git-annex does not support magic >= 2.0 and doesn't intend to, at least for now.
+        # patching in support is pretty involved and changes in recent versions of magic
+        # are hard to review since it appears to be heavily LLM generated, see git-annex
+        # commits 512f9d6bebd3, ca4bc8f22c417760967b6f.
+        magic = self.magic_1_1;
+      })
+      [
+        (overrideCabal (drv: {
+          # Hackage tarball only includes what is supported by `cabal install git-annex`,
+          # but we want e.g. completions as well. See
+          # https://web.archive.org/web/20160724083703/https://git-annex.branchable.com/bugs/bash_completion_file_is_missing_in_the_6.20160527_tarball_on_hackage/
+          # or git-annex @ 3571b077a1244330cc736181ee04b4d258a78476 doc/bugs/bash_completion_file_is_missing*
+          src = pkgs.fetchgit {
+            name = "git-annex-${super.git-annex.version}-src";
+            url = "git://git-annex.branchable.com/";
+            tag = super.git-annex.version;
+            sha256 = "sha256-eMOsguPJSiBYLBPUM8Ck7uXDt6sLwjXJRjx/p9MtIdI=";
+            # delete android and Android directories which cause issues on
+            # darwin (case insensitive directory). Since we don't need them
+            # during the build process, we can delete it to prevent a hash
+            # mismatch on darwin.
+            postFetch = ''
+              rm -r $out/doc/?ndroid*
+            '';
+          };
 
-      patches = drv.patches or [ ] ++ [
-        # Prevent .desktop files from being installed to $out/usr/share.
-        # TODO(@sternenseemann): submit upstreamable patch resolving this
-        # (this should be possible by also taking PREFIX into account).
-        ./patches/git-annex-no-usr-prefix.patch
+          patches = drv.patches or [ ] ++ [
+            # Prevent .desktop files from being installed to $out/usr/share.
+            # TODO(@sternenseemann): submit upstreamable patch resolving this
+            # (this should be possible by also taking PREFIX into account).
+            ./patches/git-annex-no-usr-prefix.patch
+            # Allow building with crypton >= 1.1 until upstream adds support
+            ./patches/git-annex-crypton-1.1.patch
+          ];
+
+          postPatch = ''
+            substituteInPlace Makefile \
+              --replace-fail 'InstallDesktopFile $(PREFIX)/bin/git-annex' \
+                             'InstallDesktopFile git-annex'
+          '';
+        }))
       ];
 
-      postPatch = ''
-        substituteInPlace Makefile \
-          --replace-fail 'InstallDesktopFile $(PREFIX)/bin/git-annex' \
-                         'InstallDesktopFile git-annex'
-      '';
-    }))
-  ];
-
   # Fix test trying to access /home directory
   shell-conduit = overrideCabal (drv: {
     postPatch = "sed -i s/home/tmp/ test/Spec.hs";
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index d276b16304db..acaf30a8b13b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -97,6 +97,7 @@ extra-packages:
   - hlint == 3.8.*                      # 2025-09-21: needed for hls with ghc-lib-parser 9.8
   - insert-ordered-containers < 0.3     # 2026-05-25: Needed for building postgrest
   - language-javascript == 0.7.0.0      # required by purescript
+  - magic <= 1.1                        # 2026-09-10: Needed for building git-annex
   - ormolu == 0.7.4.0                   # 2023-09-21: for ghc-lib-parser 9.8 compat
   - postgresql-binary < 0.15            # 2026-09-05: Needed for building postgrest
   - semaphore-compat == 1.0.*           # 2026-07-26: required to build cabal-install 3.14
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 2abd1c7152eb..78b94d7ec773 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -453760,6 +453760,24 @@ self: {
     }
   ) { inherit (pkgs) ncurses; };
 
+  magic_1_1 = callPackage (
+    {
+      mkDerivation,
+      base,
+      file,
+    }:
+    mkDerivation {
+      pname = "magic";
+      version = "1.1";
+      sha256 = "10p0gjjjwr1dda7hahwrwn5njbfhl67arq3v3nf1jr3vymlkn75j";
+      libraryHaskellDepends = [ base ];
+      librarySystemDepends = [ file ];
+      description = "Interface to C file/magic library";
+      license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { inherit (pkgs) file; };
+
   magic = callPackage (
     {
       mkDerivation,
diff --git a/pkgs/development/haskell-modules/patches/git-annex-crypton-1.1.patch b/pkgs/development/haskell-modules/patches/git-annex-crypton-1.1.patch
new file mode 100644
index 000000000000..60c326df21f7
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/git-annex-crypton-1.1.patch
@@ -0,0 +1,64 @@
+From 7ec76d40250b1762f28adf34c38ece382bf52340 Mon Sep 17 00:00:00 2001
+From: sterni <sternenseemann@systemli.org>
+Date: Thu, 10 Sep 2026 12:18:13 +0200
+Subject: [PATCH] Use ram when interacting with crypton (>= 1.1)
+
+This is a very simple patch for use in Nixpkgs which ships crypton >= 1.1
+and thus requires packages to use ram over memory when interacting with
+crypton. It makes no effort to preserve compat with older versions of
+crypton nor tries to eliminate the dependency on memory for simplicity's
+sake.
+
+Joey Hess plans to add support for crypton >= 1.1 soon, but is waiting
+on fixes in other dependencies so it can actually be used with unmodified
+Hackage dependencies. Since we've already patched those issues, we
+can implement this stop gap solution.
+---
+ Annex/Balanced.hs       | 2 +-
+ Utility/Hash/Crypton.hs | 2 +-
+ git-annex.cabal         | 3 ++-
+ 3 files changed, 4 insertions(+), 3 deletions(-)
+
+diff --git a/Annex/Balanced.hs b/Annex/Balanced.hs
+index 9005440ad6..5c085ea186 100644
+--- a/Annex/Balanced.hs
++++ b/Annex/Balanced.hs
+@@ -17,7 +17,7 @@ import Data.Maybe
+ import qualified Data.List as L
+ import Data.Bits (shiftL)
+ import qualified Data.Set as S
+-import qualified "memory" Data.ByteArray as BA
++import qualified "ram" Data.ByteArray as BA
+ 
+ -- The Int is how many UUIDs to pick.
+ type BalancedPicker = S.Set UUID -> Key -> Int -> [UUID]
+diff --git a/Utility/Hash/Crypton.hs b/Utility/Hash/Crypton.hs
+index 4d290d0150..07e5351cfa 100644
+--- a/Utility/Hash/Crypton.hs
++++ b/Utility/Hash/Crypton.hs
+@@ -69,7 +69,7 @@ module Utility.Hash.Crypton (
+ import qualified Data.ByteString as S
+ import qualified Data.ByteString.Lazy as L
+ import Data.IORef
+-import qualified "memory" Data.ByteArray as BA
++import qualified "ram" Data.ByteArray as BA
+ import "crypton" Crypto.Hash
+ 
+ import Utility.Hash.Types
+diff --git a/git-annex.cabal b/git-annex.cabal
+index 270541a008..c649a50972 100644
+--- a/git-annex.cabal
++++ b/git-annex.cabal
+@@ -289,7 +289,8 @@ Executable git-annex
+    servant-client-core,
+    warp (>= 3.2.8),
+    warp-tls (>= 3.2.2),
+-   crypton,
++   crypton (>= 1.1),
++   ram,
+    crypton-connection (>= 0.4.3),
+    crypton-x509-store,
+    tls,
+-- 
+2.55.0
+
