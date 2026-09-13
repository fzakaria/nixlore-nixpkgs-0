From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc9142.hie-bios: fix build
Date: Sun, 13 Sep 2026 23:56:20 +0000
Message-ID: <563044.patch.35a185492084@nixpkgs.nixlore.dev>
In-Reply-To: <563044@nixpkgs.nixlore.dev>
References: <563044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563044/commits/35a185492084645ecabd2cefbd313ede8e8f9a39
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 965bbfda840e..53980a2e0496 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -285,6 +285,15 @@ with haskellLib;
     })
   ] super.cabal-add;
 
+  # https://github.com/haskell/hie-bios/pull/527
+  hie-bios = appendPatches [
+    (pkgs.fetchpatch {
+      name = "support-9.14.2.patch";
+      url = "https://github.com/haskell/hie-bios/commit/9cc36d18045e967b661634e41e3b1e0ed809968d.patch";
+      hash = "sha256-WOhdMHPJqzsthPPmPAxXNQ7xP5xi4XjCrqkByY2rUBU";
+    })
+  ] super.hie-bios;
+
   stylish-haskell = appendPatches [
     (pkgs.fetchpatch {
       name = "bump-optparse-applicative.patch";
