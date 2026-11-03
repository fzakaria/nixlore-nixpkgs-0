From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/36] haskellPackages.vec: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:22 +0000
Message-ID: <582880.patch.16d571e1dbd6@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/16d571e1dbd604984cbe3cfbdcf6bf5d3c947e86
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 89f3810fb383..e65b079280c0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -826,6 +826,7 @@ with haskellLib;
   prospect = dontCheckIf self.inspection-testing.meta.broken super.prospect;
   sized = dontCheckIf self.inspection-testing.meta.broken super.sized;
   subcategories = dontCheckIf self.inspection-testing.meta.broken super.subcategories;
+  vec = dontCheckIf self.inspection-testing.meta.broken super.vec;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
