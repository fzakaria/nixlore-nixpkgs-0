From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/36] haskellPackages.algebraic-graphs_0_8: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:20:58 +0000
Message-ID: <582880.patch.403cae5c464d@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/403cae5c464d8c2032af917d368ee419fe5de2e0
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ee3a05865f39..61bb27647781 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -802,6 +802,7 @@ with haskellLib;
 
   # inspection-testing doesn't work on all archs & ABIs
   aeson-modern-tojson = dontCheckIf self.inspection-testing.meta.broken super.aeson-modern-tojson;
+  algebraic-graphs_0_8 = dontCheckIf self.inspection-testing.meta.broken super.algebraic-graphs_0_8;
   generic-lens = dontCheckIf self.inspection-testing.meta.broken super.generic-lens;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
