From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/36] haskellPackages.algebraic-graphs: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:20:56 +0000
Message-ID: <582880.patch.0d407f1e88f6@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/0d407f1e88f65c6666471e2b190a7575e12fcc7f
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix     | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index bd919f9b1cbd..34a8d1e70383 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -778,11 +778,17 @@ with haskellLib;
   ] super.turtle;
 
   # Allow inspection-testing >= 0.6 in test suite
-  algebraic-graphs = appendPatch (pkgs.fetchpatch2 {
-    name = "algebraic-graphs-0.7-allow-inspection-testing-0.6.patch";
-    url = "https://github.com/snowleopard/alga/commit/d4e43fb42db05413459fb2df493361d5a666588a.patch";
-    hash = "sha256-feGEuALVJ0Zl8zJPIfgEFry9eH/MxA0Aw7zlDq0PC/s=";
-  }) super.algebraic-graphs;
+  algebraic-graphs = lib.pipe super.algebraic-graphs [
+    (appendPatch (
+      pkgs.fetchpatch2 {
+        name = "algebraic-graphs-0.7-allow-inspection-testing-0.6.patch";
+        url = "https://github.com/snowleopard/alga/commit/d4e43fb42db05413459fb2df493361d5a666588a.patch";
+        hash = "sha256-feGEuALVJ0Zl8zJPIfgEFry9eH/MxA0Aw7zlDq0PC/s=";
+      }
+    ))
+    # inspection-testing doesn't work on all archs & ABIs
+    (dontCheckIf self.inspection-testing.meta.broken)
+  ];
 
   inspection-testing = overrideCabal (drv: {
     broken =
