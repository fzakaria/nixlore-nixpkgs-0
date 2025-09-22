From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] dhall-lsp-server: apply patch for text >= 2.1.2
Date: Mon, 22 Sep 2025 12:33:40 +0000
Message-ID: <445213.patch.8511e08473ba@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/8511e08473bae02634d3df8af79c7b80966a2ae3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7adbd08882e1945cca0f322b8d32509681606526)
---
 .../haskell-modules/configuration-common.nix  | 20 +++++++++++++++----
 .../configuration-hackage2nix/broken.yaml     |  1 -
 .../haskell-modules/hackage-packages.nix      |  2 --
 3 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ff2889ed4bc9..a30090f7ec1a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1727,10 +1727,22 @@ with haskellLib;
   # Lift bound on lens <5.3
   lsp-types_2_1_1_0 = doDistribute (doJailbreak super.lsp-types_2_1_1_0);
 
-  # 2025-03-03: dhall-lsp-server-1.1.4 requires lsp-2.1.0.0
-  dhall-lsp-server = super.dhall-lsp-server.override {
-    lsp = self.lsp_2_1_0_0;
-  };
+  dhall-lsp-server =
+    appendPatches
+      [
+        (pkgs.fetchpatch {
+          name = "dhall-lsp-server-text-2.1.2.patch";
+          url = "https://github.com/dhall-lang/dhall-haskell/commit/9f2d4d44be643229784bfc502ab49184ec82bc05.patch";
+          hash = "sha256-cwNH5+7YY8UbA9zHhTRfVaqtIMowZGfFT5Kj+wSlapA=";
+          relative = "dhall-lsp-server";
+        })
+      ]
+      (
+        # 2025-03-03: dhall-lsp-server-1.1.4 requires lsp-2.1.0.0
+        super.dhall-lsp-server.override {
+          lsp = self.lsp_2_1_0_0;
+        }
+      );
 
   # Tests disabled and broken override needed because of missing lib chrome-test-utils: https://github.com/reflex-frp/reflex-dom/issues/392
   reflex-dom-core = lib.pipe super.reflex-dom-core [
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 2f1bff24722b..615ffb5c480d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1357,7 +1357,6 @@ broken-packages:
   - dhall-check # failure in job https://hydra.nixos.org/build/233206425 at 2023-09-02
   - dhall-csv # failure in job https://hydra.nixos.org/build/233256049 at 2023-09-02
   - dhall-fly # failure in job https://hydra.nixos.org/build/233220306 at 2023-09-02
-  - dhall-lsp-server # failure in job https://hydra.nixos.org/build/307610458 at 2025-09-19
   - dhall-recursive-adt # failure in job https://hydra.nixos.org/build/233210665 at 2023-09-02
   - dhall-text # failure in job https://hydra.nixos.org/build/233253809 at 2023-09-02
   - dhall-text-shell # failure in job https://hydra.nixos.org/build/244399613 at 2024-01-01
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 8fd345d9d9db..2bf98912919a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -189293,13 +189293,11 @@ self: {
       ];
       description = "Language Server Protocol (LSP) server for Dhall";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "dhall-lsp-server";
       maintainers = [
         lib.maintainers.dalpd
         lib.maintainers.Gabriella439
       ];
-      broken = true;
     }
   ) { };
 
