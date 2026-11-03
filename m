From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/36] haskellPackages.random: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:28 +0000
Message-ID: <582880.patch.8418458eddd6@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/8418458eddd626aa610af7a9d8d34c6706250e71
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8b1e099272a9..6e4ecce9ba8b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -838,6 +838,7 @@ with haskellLib;
   fixed-vector_2_1_1_0 = dontCheckIf self.tasty-inspection-testing.meta.broken super.fixed-vector_2_1_1_0;
   heph-aligned-storable = dontCheckIf self.tasty-inspection-testing.meta.broken super.heph-aligned-storable;
   infinite-list = dontCheckIf self.tasty-inspection-testing.meta.broken super.infinite-list;
+  random = dontCheckIf self.tasty-inspection-testing.meta.broken super.random;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
