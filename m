From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] haskell.packages.ghc{94,96,98}: add missing ghc-experimental attr
Date: Mon, 23 Feb 2026 22:20:14 +0000
Message-ID: <493468.patch.9ca9e6efffd4@nixpkgs.nixlore.dev>
In-Reply-To: <493468@nixpkgs.nixlore.dev>
References: <493468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493468/commits/9ca9e6efffd4620ebd2e58a16a9c804a6da6ccf0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no way to provide this package for those older versions of GHC,
but some packages take it as an input, so we need to have the attribute
to prevent callPackage from failing.
---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 3 ++-
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 3 ++-
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 3 ++-
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 5483021c3e73..36bbe2539b5d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -58,7 +58,8 @@ self: super: {
   # Becomes a core package in GHC >= 9.10
   os-string = doDistribute self.os-string_2_0_10;
 
-  # Becomes a core package in GHC >= 9.10, no release compatible with GHC < 9.10 is available
+  # Become core packages in GHC >= 9.10, no release compatible with GHC < 9.10 is available
+  ghc-experimental = null;
   ghc-internal = null;
   # Become core packages in GHC >= 9.10, but aren't uploaded to Hackage
   ghc-toolchain = null;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 414ad17b0c81..f7603f5a088d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -66,7 +66,8 @@ in
   # Becomes a core package in GHC >= 9.10
   os-string = doDistribute self.os-string_2_0_10;
 
-  # Becomes a core package in GHC >= 9.10, no release compatible with GHC < 9.10 is available
+  # Become core packages in GHC >= 9.10, no release compatible with GHC < 9.10 is available
+  ghc-experimental = null;
   ghc-internal = null;
   # Become core packages in GHC >= 9.10, but aren't uploaded to Hackage
   ghc-toolchain = null;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 84238d0fcde5..9150d4031bc7 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -66,7 +66,8 @@ in
   # Becomes a core package in GHC >= 9.10
   os-string = doDistribute self.os-string_2_0_10;
 
-  # Becomes a core package in GHC >= 9.10, no release compatible with GHC < 9.10 is available
+  # Become core packages in GHC >= 9.10, no release compatible with GHC < 9.10 is available
+  ghc-experimental = null;
   ghc-internal = null;
   # Become core packages in GHC >= 9.10, but aren't uploaded to Hackage
   ghc-toolchain = null;
