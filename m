From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dhall-lsp-server: apply patch for text >= 2.1.2
Date: Sat, 20 Sep 2025 22:00:35 +0000
Message-ID: <444786.patch.6237b2185126@nixpkgs.nixlore.dev>
In-Reply-To: <444786@nixpkgs.nixlore.dev>
References: <444786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444786/commits/6237b2185126769cdff5ecc9b037b749509f0885
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 20 +++++++++++++++----
 .../configuration-hackage2nix/broken.yaml     |  1 -
 .../haskell-modules/hackage-packages.nix      |  2 --
 3 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6da545b0bc18..b3e3018381da 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1768,10 +1768,22 @@ with haskellLib;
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
index eb87a82364bb..d8ee002062d0 100644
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
index 6c207cb876cd..170d1fed725d 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -189315,13 +189315,11 @@ self: {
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
 
