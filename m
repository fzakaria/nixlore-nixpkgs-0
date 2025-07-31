From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] haskell.packages.ghc{94,96,98}.ghc-lib-parser: fix eval
Date: Thu, 31 Jul 2025 10:48:41 +0000
Message-ID: <429810.patch.1b5377100b83@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/1b5377100b83e18d0b6b4e18fe2dadbadaf98e0f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ghc-lib-parser expression is now created by running cabal2nix via
GHC 9.10. This means that the conditional dependency ghc-internal is now
added, but this is only available from GHC 9.10 onwards. Since this is
not required when building with older compilers, we just set it to null.
---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 3 +++
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 3 +++
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 3 +++
 3 files changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 3eafec49daf1..eb3f0b0c4bb8 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -59,6 +59,9 @@ self: super: {
   # Becomes a core package in GHC >= 9.10
   os-string = doDistribute self.os-string_2_0_7;
 
+  # Becomes a core package in GHC >= 9.10, no release compatible with GHC < 9.10 is available
+  ghc-internal = null;
+
   # only broken for >= 9.6
   calligraphy = doDistribute (unmarkBroken super.calligraphy);
 
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 779f171fff5c..a4e2045b71b7 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -67,6 +67,9 @@ in
   # Becomes a core package in GHC >= 9.10
   os-string = doDistribute self.os-string_2_0_7;
 
+  # Becomes a core package in GHC >= 9.10, no release compatible with GHC < 9.10 is available
+  ghc-internal = null;
+
   # Needs base-orphans for GHC < 9.8 / base < 4.19
   some = addBuildDepend self.base-orphans super.some;
 
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index e1541da76025..9a435e4c5f9d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -67,6 +67,9 @@ in
   # Becomes a core package in GHC >= 9.10
   os-string = doDistribute self.os-string_2_0_7;
 
+  # Becomes a core package in GHC >= 9.10, no release compatible with GHC < 9.10 is available
+  ghc-internal = null;
+
   #
   # Version upgrades
   #
