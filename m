From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/36] haskellPackages.subcategories: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:21 +0000
Message-ID: <582880.patch.7ebb3cbe6817@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/7ebb3cbe68172d05dccd584458dc642a6f329d5d
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b6896d172534..89f3810fb383 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -825,6 +825,7 @@ with haskellLib;
   prolens = dontCheckIf self.inspection-testing.meta.broken super.prolens;
   prospect = dontCheckIf self.inspection-testing.meta.broken super.prospect;
   sized = dontCheckIf self.inspection-testing.meta.broken super.sized;
+  subcategories = dontCheckIf self.inspection-testing.meta.broken super.subcategories;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
