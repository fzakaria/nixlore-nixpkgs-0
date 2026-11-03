From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/36] haskellPackages.prospect: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:19 +0000
Message-ID: <582880.patch.a303acc28717@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/a303acc28717f52f305ea32528e3c2411cebf8b7
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9f9caf0c03fb..131df98f1291 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -823,6 +823,7 @@ with haskellLib;
   polysemy-plugin = dontCheckIf self.inspection-testing.meta.broken super.polysemy-plugin;
   postgresql-simple = dontCheckIf self.inspection-testing.meta.broken super.postgresql-simple;
   prolens = dontCheckIf self.inspection-testing.meta.broken super.prolens;
+  prospect = dontCheckIf self.inspection-testing.meta.broken super.prospect;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
