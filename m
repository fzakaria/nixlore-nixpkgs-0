From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/51] haskell.packages.ghc98.haskell-language-server: fix build
Date: Tue, 11 Nov 2025 09:59:49 +0000
Message-ID: <460624.patch.eb05db8dfe90@nixpkgs.nixlore.dev>
In-Reply-To: <460624@nixpkgs.nixlore.dev>
References: <460624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460624/commits/eb05db8dfe90d3071ff873d74492a28729add29e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was complaining about different versions of some regex dependency in
the closure, the differing one introduced by hls-plugin-api.

GHC 9.6 didn't fail that way, but I figured such a change can't hurt
either, for consistency.

(cherry picked from commit 7f8ab22df9c6e9ffb088e3e6b2edd387df9a9b10)
---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 2 ++
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 5c2be32d1d5e..41b81b6ba15f 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -222,6 +222,7 @@ in
           self.floskell
           self.markdown-unlit
         ] super.haskell-language-server;
+        hls-plugin-api = super.hls-plugin-api;
         hlint = self.hlint_3_8;
         ormolu = self.ormolu_0_7_4_0;
         retrie = doJailbreak (unmarkBroken super.retrie);
@@ -232,6 +233,7 @@ in
     floskell
     fourmolu
     haskell-language-server
+    hls-plugin-api
     hlint
     ormolu
     retrie
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 01f9d43a269f..8b430b143451 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -126,6 +126,7 @@ in
           self.floskell
           self.markdown-unlit
         ] super.haskell-language-server;
+        hls-plugin-api = super.hls-plugin-api;
         hlint = self.hlint_3_8;
         ormolu = self.ormolu_0_7_4_0;
         retrie = doJailbreak (unmarkBroken super.retrie);
@@ -136,6 +137,7 @@ in
     floskell
     fourmolu
     haskell-language-server
+    hls-plugin-api
     hlint
     ormolu
     retrie
