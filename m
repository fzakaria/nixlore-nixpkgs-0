From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] haskellPackages.split: disable tests to break cycle with QC
Date: Sat, 14 Nov 2026 13:26:17 +0000
Message-ID: <588173.patch.509c39cff9a0@nixpkgs.nixlore.dev>
In-Reply-To: <588173@nixpkgs.nixlore.dev>
References: <588173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588173/commits/509c39cff9a0889d63407f00cb25595391173355
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QuickCheck's test suite now depends on split.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 3330a8433c37..20dbe9c4b061 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1070,6 +1070,9 @@ builtins.intersectAttrs super {
   splitmix = dontCheck super.splitmix;
   splitmix_0_1_1 = dontCheck super.splitmix_0_1_1;
 
+  # Break infinite recursion cycle between QuickCheck and split
+  split = dontCheck super.split;
+
   # Break infinite recursion
   # hedgehog (dep)→ async (dep)→ unordered-containers (test)→ nothunks (test)→ hedgehog
   nothunks = dontCheck super.nothunks;
