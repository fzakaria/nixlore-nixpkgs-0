From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.polysemy-plugin: apply patch to support doctest 0.25
Date: Mon, 21 Sep 2026 17:20:14 +0000
Message-ID: <565610.patch.34a0be6bb39a@nixpkgs.nixlore.dev>
In-Reply-To: <565610@nixpkgs.nixlore.dev>
References: <565610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565610/commits/34a0be6bb39a973f47cb95ad6477fa761fec02cb
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 19449a754dda..668008cc73c0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2685,6 +2685,15 @@ with haskellLib;
     includes = [ "polysemy.cabal" ];
   }) super.polysemy;
 
+  # https://github.com/polysemy-research/polysemy/pull/495
+  polysemy-plugin = appendPatch (fetchpatch {
+    name = "support-doctest-0.25.patch";
+    url = "https://github.com/polysemy-research/polysemy/commit/c2c17a41f8284bb8fdf71b240a75f23af426e661.patch";
+    hash = "sha256-RSVfEUr6LyciT+T00ARff/3hND3neDhkGtYURHzRBzM";
+    includes = [ "polysemy-plugin.cabal" ];
+    relative = "polysemy-plugin";
+  }) super.polysemy-plugin;
+
   html-charset = dontCheck super.html-charset;
 
   # bytestring <0.11.0, optparse-applicative <0.13.0
