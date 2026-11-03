From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/36] haskellPackages.sized: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:20 +0000
Message-ID: <582880.patch.69a4922a1c84@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/69a4922a1c843aca4a367b20ff8c72afc3716806
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 131df98f1291..b6896d172534 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -824,6 +824,7 @@ with haskellLib;
   postgresql-simple = dontCheckIf self.inspection-testing.meta.broken super.postgresql-simple;
   prolens = dontCheckIf self.inspection-testing.meta.broken super.prolens;
   prospect = dontCheckIf self.inspection-testing.meta.broken super.prospect;
+  sized = dontCheckIf self.inspection-testing.meta.broken super.sized;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
