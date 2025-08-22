From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.crucible: apply fix for base >= 4.20 (foldl' export)
Date: Fri, 22 Aug 2025 11:11:35 +0000
Message-ID: <435853.patch.edb81375b635@nixpkgs.nixlore.dev>
In-Reply-To: <435853@nixpkgs.nixlore.dev>
References: <435853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435853/commits/edb81375b6356843b50578b905f7dec5d8803fb1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 26 ++++++++++++++-----
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 77eca2e36103..b03b0257e98d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3082,14 +3082,26 @@ with haskellLib;
     || hostPlatform.isDarwin
   ) super.monad-bayes;
 
-  # 2025-04-13: jailbreak to allow th-abstraction >= 0.7
-  crucible = warnAfterVersion "0.7.2" (
-    doJailbreak (
-      super.crucible.override {
+  crucible =
+    lib.pipe
+      (super.crucible.override {
         what4 = self.what4_1_7;
-      }
-    )
-  );
+      })
+      [
+        # 2025-04-13: jailbreak to allow th-abstraction >= 0.7
+        (warnAfterVersion "0.7.2")
+        doJailbreak
+
+        # Prevent clashes with now exported Prelude.foldl'
+        (appendPatch (
+          pkgs.fetchpatch {
+            name = "base-4.20-foldl'.patch";
+            url = "https://github.com/GaloisInc/crucible/commit/10f372e4b0389dd3966e04163dcd67d71e651709.patch";
+            relative = "crucible";
+            sha256 = "sha256-frxTs5SB1ENjH+X0lIlQ8k6pDIDOANylrqIOQpEtObU=";
+          }
+        ))
+      ];
 
   crucible-llvm = super.crucible-llvm.override {
     what4 = self.what4_1_7;
