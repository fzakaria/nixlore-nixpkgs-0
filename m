From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/36] haskellPackages.fixed-vector_2_1_1_0: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:25 +0000
Message-ID: <582880.patch.cd375267284a@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/cd375267284a1eb0ba8ac512791d33b655e0351c
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 63f3cd0c23a5..2f1c8beb010e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -835,6 +835,7 @@ with haskellLib;
 
   # inspection-testing doesn't work on all archs & ABIs and tasty-inspection-testing uses it
   fixed-vector = dontCheckIf self.tasty-inspection-testing.meta.broken super.fixed-vector;
+  fixed-vector_2_1_1_0 = dontCheckIf self.tasty-inspection-testing.meta.broken super.fixed-vector_2_1_1_0;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
