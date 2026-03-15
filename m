From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] haskellPackages.avif: use -std=gnu17 with GCC 15
Date: Sun, 15 Mar 2026 12:55:33 +0000
Message-ID: <500056.patch.bac91ef9338e@nixpkgs.nixlore.dev>
In-Reply-To: <500056@nixpkgs.nixlore.dev>
References: <500056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500056/commits/bac91ef9338e977cb58770cf7bd79acf4eef11f3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

avif.h will use [[nodiscard]] if the used C standard supports it.
language-c and thus c2hs don't support this C23 construct yet, so
we need to continue using gnu17 (which was the default with GCC 14).
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c0826bfa8963..fec72e288238 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1993,6 +1993,14 @@ with haskellLib;
     })
   ] super.moto;
 
+  # c2hs/language-c don't support C23 [[nodiscard]] yet: https://github.com/visq/language-c/issues/107.
+  # To work around this, we tell the preprocessor of GCC 15 to use an older standard (the GCC 14 default).
+  avif =
+    if pkgs.stdenv.hasCC && pkgs.stdenv.cc.isGNU then
+      appendConfigureFlags [ "--c2hs-options=--cppopts=-std=gnu17" ] super.avif
+    else
+      super.avif;
+
   # Readline uses Distribution.Simple from Cabal 2, in a way that is not
   # compatible with Cabal 3. No upstream repository found so far
   readline = appendPatch ./patches/readline-fix-for-cabal-3.patch super.readline;
