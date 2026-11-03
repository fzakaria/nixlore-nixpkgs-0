From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/36] haskellPackages.hkt: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:07 +0000
Message-ID: <582880.patch.05a80904cbbd@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/05a80904cbbdb9d430d226f4cded219874794828
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 04c161c536a7..93c5db110949 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -812,6 +812,7 @@ with haskellLib;
   generic-optics = dontCheckIf self.inspection-testing.meta.broken super.generic-optics;
   generic-optics_2_3_0_0 = dontCheckIf self.inspection-testing.meta.broken super.generic-optics_2_3_0_0;
   ghc-justdoit = dontCheckIf self.inspection-testing.meta.broken super.ghc-justdoit;
+  hkt = dontCheckIf self.inspection-testing.meta.broken super.hkt;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
