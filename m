From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] haskell.packages.*.hpack: adjust to 0.37.0 -> 0.38.1
Date: Mon, 28 Jul 2025 23:02:05 +0000
Message-ID: <429212.patch.2ad296e00012@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/2ad296e00012c5073b5c7302c02592bb2f3ce074
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 11 ----------
 .../configuration-ghc-8.10.x.nix              |  2 +-
 .../configuration-ghc-9.0.x.nix               |  2 +-
 .../configuration-ghc-9.12.x.nix              |  3 ---
 .../haskell-modules/configuration-nix.nix     | 22 +++++++++----------
 5 files changed, 12 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9f076876ae7b..4e95a1b80346 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -102,9 +102,6 @@ with haskellLib;
         cabalInstallOverlay = cself: csuper: {
           Cabal = cself.Cabal_3_14_2_0;
           Cabal-syntax = cself.Cabal-syntax_3_14_2_0;
-
-          # Only needed for cabal2nix, hpack < 0.37 forbids Cabal >= 3.14
-          hpack = cself.hpack_0_38_1;
         };
       in
       {
@@ -2096,14 +2093,6 @@ with haskellLib;
     )
   );
 
-  stack = super.stack.overrideScope (
-    self: super: {
-      # stack needs to be built with the same hpack version that the upstream releases use.
-      # https://github.com/NixOS/nixpkgs/issues/223390
-      hpack = self.hpack_0_38_1;
-    }
-  );
-
   # ShellCheck < 0.10.0 needs to be adjusted for changes in fgl >= 5.8
   # https://github.com/koalaman/shellcheck/issues/2677
   ShellCheck_0_9_0 = doJailbreak (
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
index 38f53d3e04c9..cefef1002dd8 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
@@ -134,7 +134,7 @@ self: super: {
   hlint = self.hlint_3_4_1;
 
   # test suite depends on vcr since hpack >= 0.38.1 which requires GHC2021
-  hpack_0_38_1 = dontCheck super.hpack_0_38_1;
+  hpack = dontCheck super.hpack;
 
   mime-string = disableOptimization super.mime-string;
 
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index ab90e94de5ca..ec06b15eea9d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -118,7 +118,7 @@ self: super: {
       (markBroken super.haskell-language-server);
 
   # test suite depends on vcr since hpack >= 0.38.1 which requires GHC2021
-  hpack_0_38_1 = dontCheck super.hpack_0_38_1;
+  hpack = dontCheck super.hpack;
 
   # Needs to use ghc-lib due to incompatible GHC
   ghc-tags = doDistribute self.ghc-tags_1_5;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index aa54524686df..08a5a8e40107 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -171,7 +171,4 @@ with haskellLib;
       })
     ];
   }) (dontCheck (doJailbreak super.doctest-parallel)); # Cabal >=2.4 && <3.13
-
-  # Allow Cabal 3.14
-  hpack = doDistribute self.hpack_0_38_1;
 }
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 5c5a46e167f5..4511361456b9 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1782,18 +1782,16 @@ builtins.intersectAttrs super {
   xmobar = enableSeparateBinOutput super.xmobar;
 
   # These test cases access the network
-  hpack_0_38_1 = doDistribute (
-    overrideCabal (drv: {
-      testFlags = drv.testFlags or [ ] ++ [
-        "--skip"
-        "/Hpack.Defaults/ensureFile/with 404/does not create any files/"
-        "--skip"
-        "/Hpack.Defaults/ensureFile/downloads file if missing/"
-        "--skip"
-        "/EndToEnd/hpack/defaults/fails if defaults don't exist/"
-      ];
-    }) super.hpack_0_38_1
-  );
+  hpack = overrideCabal (drv: {
+    testFlags = drv.testFlags or [ ] ++ [
+      "--skip"
+      "/Hpack.Defaults/ensureFile/with 404/does not create any files/"
+      "--skip"
+      "/Hpack.Defaults/ensureFile/downloads file if missing/"
+      "--skip"
+      "/EndToEnd/hpack/defaults/fails if defaults don't exist/"
+    ];
+  }) super.hpack;
 
   # 2024-08-09: Disable some cabal-doctest tests pending further investigation.
   inherit
