From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] haskellPackages.cabal2nix-unstable: build against jailbroken hpack
Date: Sun, 17 May 2026 14:04:05 +0000
Message-ID: <521260.patch.c7c781f9ad3b@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/c7c781f9ad3bda9bc25a2d30cf595e8613716065
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream hpack does not allow Cabal 3.18 yet, but builds without
modifications (see linked issue).
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d47513da318c..2d7ab278e0af 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -99,6 +99,10 @@ with haskellLib;
         cabalInstallOverlay = cself: csuper: {
           Cabal = cself.Cabal_3_18_1_0;
           Cabal-syntax = cself.Cabal-syntax_3_18_1_0;
+
+          # Forbids Cabal >= 3.18
+          # https://github.com/sol/hpack/issues/653
+          hpack = doJailbreak (super.hpack.override { Cabal = cself.Cabal; });
         };
       in
       {
