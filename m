From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/36] haskellPackages.data-elevator: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:20:59 +0000
Message-ID: <582880.patch.9cf018f687b6@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/9cf018f687b6d331d7831066c1d0d67b2fecc974
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 61bb27647781..c777f9abd30c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -803,6 +803,7 @@ with haskellLib;
   # inspection-testing doesn't work on all archs & ABIs
   aeson-modern-tojson = dontCheckIf self.inspection-testing.meta.broken super.aeson-modern-tojson;
   algebraic-graphs_0_8 = dontCheckIf self.inspection-testing.meta.broken super.algebraic-graphs_0_8;
+  data-elevator = dontCheckIf self.inspection-testing.meta.broken super.data-elevator;
   generic-lens = dontCheckIf self.inspection-testing.meta.broken super.generic-lens;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
