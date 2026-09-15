From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskellPackages.turtle: apply bound patches
Date: Tue, 15 Sep 2026 14:04:48 +0000
Message-ID: <563594.patch.9aa7e277d087@nixpkgs.nixlore.dev>
In-Reply-To: <563594@nixpkgs.nixlore.dev>
References: <563594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563594/commits/9aa7e277d087f17878715de2f69479e364c96297
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 213611a8ee5a..0a64d18e0100 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -805,6 +805,17 @@ with haskellLib;
       sha256 = "sha256-EqvMQpRz/7hbY6wJ0xG8Ou6oKhwWdpjzBv+NPW6tnSY=";
       includes = [ "src/Turtle/Prelude.hs" ];
     })
+    # https://github.com/Gabriella439/turtle/pull/464
+    (fetchpatch {
+      name = "allow-ghc-9.14.patch";
+      url = "https://github.com/Gabriella439/turtle/commit/a4c0c1de8a69e31843b8b2ded720e5de388c1712.patch";
+      sha256 = "sha256-itTd48DB4JQdnMoUDF7RsTHAN72YIfCSJ/V3k3ieqIA";
+    })
+    (fetchpatch {
+      name = "allow-lts-25.patch";
+      url = "https://github.com/Gabriella439/turtle/commit/0205bf989d471cbc5225f7529c2d42c52e29ef14.patch";
+      sha256 = "sha256-5vElzfhWekfA8t70wVivka39whksshHEnOSNMlEEufg";
+    })
   ] super.turtle;
 
   inspection-testing = overrideCabal (drv: {
