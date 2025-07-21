From: "Alhussein Khalil" <alhussein.khalil.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Jailbreaking and fixing test suite of haskellPackages.smh
Date: Mon, 21 Jul 2025 19:26:58 +0000
Message-ID: <427226.patch.a9cb2f8dab55@nixpkgs.nixlore.dev>
In-Reply-To: <427226@nixpkgs.nixlore.dev>
References: <427226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427226/commits/a9cb2f8dab551be8855926ab3f9135059af16c5b
X-GitHub-Login: los-ak4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix      | 15 +++++++++++++++
 .../configuration-hackage2nix/broken.yaml         |  1 -
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 605e705745d0..2ad4978c3abd 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3234,6 +3234,21 @@ with haskellLib;
   # and therefore aren't uploaded to hackage
   # Needs to be fixed upstream
   haskore = dontCheck (doJailbreak super.haskore);
+
+  # 2025-7-21: Jailbreak to relax bounds lens <5.3, megaparsec <9.7.
+  # The test suite does not know how to find the 'smh' binary. (Expects a ./smh executable.)
+  smh = overrideCabal (drv: {
+    src = pkgs.fetchFromGitHub {
+      owner = "DanRyba253";
+      repo = "smh";
+      rev = "b791ee558d2a2e5c0eb7653c68f3f8a8ae58a551";
+      sha256 = "sha256-p4Q4z2iQeO7PqKk1Ou4EVaMZkjIGmEV9PjFfi5Fz+LA=";
+    };
+    testSystemDepends = (drv.testSystemDepends or [ ]) ++ [ pkgs.which ];
+    preCheck = ''ln -sf dist/build/smh/smh ./smh
+               chmod +x ./smh'';
+   }) (doJailbreak super.smh);
+
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index ff7ec02444af..ff7bb97cea8e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -5622,7 +5622,6 @@ broken-packages:
   - smawk # failure in job https://hydra.nixos.org/build/233258699 at 2023-09-02
   - sme # failure in job https://hydra.nixos.org/build/233208306 at 2023-09-02
   - smerdyakov # failure in job https://hydra.nixos.org/build/233238735 at 2023-09-02
-  - smh # failure in job https://hydra.nixos.org/build/253695707 at 2024-03-31
   - smiles # failure in job https://hydra.nixos.org/build/233197831 at 2023-09-02
   - SmithNormalForm # failure in job https://hydra.nixos.org/build/233253620 at 2023-09-02
   - smoothie # failure in job https://hydra.nixos.org/build/233250042 at 2023-09-02
