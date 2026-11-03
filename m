From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/36] haskellPackages.loopbreaker: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:11 +0000
Message-ID: <582880.patch.01354e1ad154@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/01354e1ad154aef081f29bfe76f44f396dd46718
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c27ce3eff891..d6f4077368b2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -816,6 +816,7 @@ with haskellLib;
   large-hashable = dontCheckIf self.inspection-testing.meta.broken super.large-hashable;
   linear-base = dontCheckIf self.inspection-testing.meta.broken super.linear-base;
   linear-base_0_7_0 = dontCheckIf self.inspection-testing.meta.broken super.linear-base_0_7_0;
+  loopbreaker = dontCheckIf self.inspection-testing.meta.broken super.loopbreaker;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
