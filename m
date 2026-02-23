From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] haskellPackages.distributors: disable broken doctests
Date: Mon, 23 Feb 2026 22:20:55 +0000
Message-ID: <493468.patch.40780ca47098@nixpkgs.nixlore.dev>
In-Reply-To: <493468@nixpkgs.nixlore.dev>
References: <493468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493468/commits/40780ca470986768f47d0b68fb337c2b3cc9b5b8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No clue what's going on there, asked upstream.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a4bd44c06872..2efdb4c0539a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -407,6 +407,10 @@ with haskellLib;
   # https://codeberg.org/noiioiu/comonad-coactions/issues/1
   comonad-coactions = dontCheck super.comonad-coactions;
 
+  # doctests don't evaluate properly
+  # https://github.com/morphismtech/distributors/issues/23
+  distributors = dontCheck super.distributors;
+
   # Needs QuickCheck >= 2.16
   # https://github.com/input-output-hk/io-sim/issues/248
   io-sim = dontCheck super.io-sim;
