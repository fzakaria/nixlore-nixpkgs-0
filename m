From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: fix typos of `__darwinAllowLocalNetworking` argument
Date: Sat, 18 Apr 2026 21:38:00 +0000
Message-ID: <511241.patch.74fe81b7a3ae@nixpkgs.nixlore.dev>
In-Reply-To: <511241@nixpkgs.nixlore.dev>
References: <511241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511241/commits/74fe81b7a3ae191fcd8c3c90d7cdf2ed6588f0d2
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 7e7720dd9f82..4d12e580a9c5 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -1134,8 +1134,8 @@ lib.fix (
     // optionalAttrs (disallowedRequisites != [ ] || disallowGhcReference) {
       disallowedRequisites = disallowedRequisites ++ (if disallowGhcReference then [ ghc ] else [ ]);
     }
-    // optionalAttrs (__darwinAllowLocalNetworking || args ? __darwinLocalNetworking) {
-      __darwinAllowLocalNetworking = true;
+    // optionalAttrs (__darwinAllowLocalNetworking || args ? __darwinAllowLocalNetworking) {
+      inherit __darwinAllowLocalNetworking;
     }
   )
 )
