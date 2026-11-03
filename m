From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/36] haskellPackages.linear-base: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:09 +0000
Message-ID: <582880.patch.3e66a486feb3@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/3e66a486feb3a053608cbcc83d062ee5cc108378
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a1a81bc96262..90d86d3aeb06 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -814,6 +814,7 @@ with haskellLib;
   ghc-justdoit = dontCheckIf self.inspection-testing.meta.broken super.ghc-justdoit;
   hkt = dontCheckIf self.inspection-testing.meta.broken super.hkt;
   large-hashable = dontCheckIf self.inspection-testing.meta.broken super.large-hashable;
+  linear-base = dontCheckIf self.inspection-testing.meta.broken super.linear-base;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
