From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell.packages.ghc96.haskell-language-server: fix build
Date: Mon, 03 Nov 2025 08:28:41 +0000
Message-ID: <458029.patch.a36931ccf2c4@nixpkgs.nixlore.dev>
In-Reply-To: <458029@nixpkgs.nixlore.dev>
References: <458029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458029/commits/a36931ccf2c4a5d146c5617708ad199276e2547a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dependency is only needed for the "plugin-tutorial" executable.
This is only built with GHC 9.6 and 9.8, but the expression is created
with GHC 9.10. Thus add the missing dependency.

It would be better to just disable that tutorial, but I didn't find a
quick way of doing that - toggling the related flag did not work.

This only fixed the build for GHC 9.6 for me, GHC 9.8 failed with a
different error right after.
---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 1 +
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 987897276982..5c2be32d1d5e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -220,6 +220,7 @@ in
         haskell-language-server = addBuildDepends [
           self.retrie
           self.floskell
+          self.markdown-unlit
         ] super.haskell-language-server;
         hlint = self.hlint_3_8;
         ormolu = self.ormolu_0_7_4_0;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 58e801c64ba9..01f9d43a269f 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -124,6 +124,7 @@ in
         haskell-language-server = addBuildDepends [
           self.retrie
           self.floskell
+          self.markdown-unlit
         ] super.haskell-language-server;
         hlint = self.hlint_3_8;
         ormolu = self.ormolu_0_7_4_0;
