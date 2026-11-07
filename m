From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.freetype2: use system zlib
Date: Sat, 07 Nov 2026 19:34:24 +0000
Message-ID: <584658.patch.26c4c2f8f5c8@nixpkgs.nixlore.dev>
In-Reply-To: <584658@nixpkgs.nixlore.dev>
References: <584658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584658/commits/26c4c2f8f5c8183e458948ff6407d1756b50677e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-nix.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index af16d9d41373..40dfc93ff211 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -53,6 +53,17 @@ builtins.intersectAttrs super {
   # Apply NixOS-specific patches.
   ghc-paths = appendPatch ./patches/ghc-paths-nix.patch super.ghc-paths;
 
+  freetype2 = overrideCabal (drv: {
+    librarySystemDepends = (drv.librarySystemDepends or [ ]) ++ [ pkgs.zlib ];
+    postPatch = (drv.postPatch or "") + ''
+      # Cabal's include-dirs must not select the bundled zlib header.
+      rm freetype2/src/gzip/zlib.h
+      substituteInPlace freetype2.cabal \
+        --replace-fail '  cc-options:' \
+          $'  extra-libraries: z\n  cc-options: -DFT_CONFIG_OPTION_SYSTEM_ZLIB'
+    '';
+  }) super.freetype2;
+
   #######################################
   ### HASKELL-LANGUAGE-SERVER SECTION ###
   #######################################
