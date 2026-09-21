From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.polysemy: apply patch to support doctest 0.25
Date: Mon, 21 Sep 2026 17:20:13 +0000
Message-ID: <565610.patch.3e2d7a6d3712@nixpkgs.nixlore.dev>
In-Reply-To: <565610@nixpkgs.nixlore.dev>
References: <565610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565610/commits/3e2d7a6d3712518034c93e7b368ce9854fdea073
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5ff7bb190e7f..19449a754dda 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2677,6 +2677,14 @@ with haskellLib;
   # https://github.com/fused-effects/fused-effects/issues/473
   fused-effects = doJailbreak super.fused-effects;
 
+  # https://github.com/polysemy-research/polysemy/pull/495
+  polysemy = appendPatch (fetchpatch {
+    name = "support-doctest-0.25.patch";
+    url = "https://github.com/polysemy-research/polysemy/commit/26235c0bf8bae18de44901836b9412d7c2c9603e.patch";
+    hash = "sha256-RZh+jJWB7uYL2jmCErcPZ3uT3Wm4wpeLnzmkopLDEAQ";
+    includes = [ "polysemy.cabal" ];
+  }) super.polysemy;
+
   html-charset = dontCheck super.html-charset;
 
   # bytestring <0.11.0, optparse-applicative <0.13.0
