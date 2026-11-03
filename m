From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/36] haskellPackages.vector: mark broken on the immediate dependency
Date: Tue, 03 Nov 2026 23:21:30 +0000
Message-ID: <582880.patch.08869ff787f3@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/08869ff787f34e2be184f57c1ce60c0b60425b16
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9913a07dc77a..f32cfbdb77ce 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -292,8 +292,8 @@ with haskellLib;
       "vector-tests-O0"
       "vector-tests-O2"
     ];
-    # inspection-testing doesn't work on all archs & ABIs
-    doCheck = super.vector.doCheck && !self.inspection-testing.meta.broken;
+    # tasty-inspection-testing doesn't work on all archs & ABIs
+    doCheck = super.vector.doCheck && !self.tasty-inspection-testing.meta.broken;
   }) super.vector;
 
   # https://github.com/lspitzner/data-tree-print/issues/4
