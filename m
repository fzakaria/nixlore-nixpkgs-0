From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/36] haskellPackages.fixed-vector: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:24 +0000
Message-ID: <582880.patch.dd4cee965a22@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/dd4cee965a2291f5070a42ad151143dde5db3ded
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2a152cc2c4a4..63f3cd0c23a5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -833,6 +833,9 @@ with haskellLib;
     broken = drv.broken or self.inspection-testing.meta.broken;
   }) super.tasty-inspection-testing;
 
+  # inspection-testing doesn't work on all archs & ABIs and tasty-inspection-testing uses it
+  fixed-vector = dontCheckIf self.tasty-inspection-testing.meta.broken super.fixed-vector;
+
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
   pfile = doJailbreak super.pfile;
