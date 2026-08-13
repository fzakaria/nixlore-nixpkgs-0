From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] haskell.packages.ghc914.ghc-exactprint: adjust to 1.14.0.0 -> 1.14.1.0
Date: Thu, 13 Aug 2026 10:04:06 +0000
Message-ID: <552232.patch.5a6a8cded2ad@nixpkgs.nixlore.dev>
In-Reply-To: <552232@nixpkgs.nixlore.dev>
References: <552232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552232/commits/5a6a8cded2ad2e5fcf6dfe8083c5ea534ce2868c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.14.x.nix      | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 55f3179108bf..af60ab245fe6 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -80,7 +80,7 @@ with haskellLib;
   # Version upgrades
   #
 
-  ghc-exactprint = doDistribute self.ghc-exactprint_1_14_0_0;
+  ghc-exactprint = doDistribute self.ghc-exactprint_1_14_1_0;
 
   #
   # Jailbreaks
@@ -131,14 +131,17 @@ with haskellLib;
   haskell-debugger-view = doDistribute (unmarkBroken super.haskell-debugger-view);
   haskell-debugger = doDistribute (doJailbreak super.haskell-debugger); # hie-bios < 0.18, random >=1.3.1
 
-  ghc-exactprint_1_14_0_0 = addBuildDepends [
+  ghc-exactprint_1_14_1_0 = addBuildDepends [
     # cabal2nix drops conditional block: impl (ghc >= 9.14)
+    self.containers
     self.Diff
-    self.extra
+    self.directory
+    self.filepath
     self.ghc-paths
     self.silently
+    self.syb
     self.HUnit
-  ] super.ghc-exactprint_1_14_0_0;
+  ] super.ghc-exactprint_1_14_1_0;
 
   #
   # Test suite issues
