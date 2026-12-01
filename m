From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.lib.linkWithGold: deprecate
Date: Tue, 01 Dec 2026 04:44:26 +0000
Message-ID: <595942.patch.9dd8c7f35840@nixpkgs.nixlore.dev>
In-Reply-To: <595942@nixpkgs.nixlore.dev>
References: <595942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595942/commits/9dd8c7f3584056bd21cedc4c4aa6271bf0966ce2
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gold linker is deprecated in GNU binutils and will be removed from
Nixpkgs. There are no in-tree users left.

Assisted-by: Claude Opus 5.5
---
 pkgs/development/haskell-modules/lib/compose.nix | 8 +++++---
 pkgs/development/haskell-modules/lib/default.nix | 5 +----
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
index 372a9417906a..29884c3fc638 100644
--- a/pkgs/development/haskell-modules/lib/compose.nix
+++ b/pkgs/development/haskell-modules/lib/compose.nix
@@ -446,10 +446,12 @@ rec {
     });
 
   /*
-    Use the gold linker. It is a linker for ELF that is designed
-    "to run as fast as possible on modern systems"
+    Use the gold linker. Deprecated: gold is deprecated in GNU binutils and
+    will be removed from Nixpkgs. GHC uses ld.bfd by default.
   */
-  linkWithGold = appendConfigureFlag "--ghc-option=-optl-fuse-ld=gold --ld-option=-fuse-ld=gold --with-ld=ld.gold";
+  linkWithGold = lib.warn "haskell.lib.linkWithGold is deprecated, since the gold linker is deprecated in GNU binutils and will be removed from Nixpkgs. Drop the call to use GHC's default linker." (
+    appendConfigureFlag "--ghc-option=-optl-fuse-ld=gold --ld-option=-fuse-ld=gold --with-ld=ld.gold"
+  );
 
   /*
     link executables statically against haskell libs to reduce
diff --git a/pkgs/development/haskell-modules/lib/default.nix b/pkgs/development/haskell-modules/lib/default.nix
index 665d8429631d..08f4f5554d01 100644
--- a/pkgs/development/haskell-modules/lib/default.nix
+++ b/pkgs/development/haskell-modules/lib/default.nix
@@ -263,10 +263,7 @@ rec {
   */
   documentationTarball = compose.documentationTarball;
 
-  /*
-    Use the gold linker. It is a linker for ELF that is designed
-    "to run as fast as possible on modern systems"
-  */
+  # Use the gold linker. Deprecated, see `haskell.lib.compose.linkWithGold`.
   linkWithGold = compose.linkWithGold;
 
   /*
