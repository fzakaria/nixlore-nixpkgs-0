From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/29] haskellPackages.mkDerivation: pass -j to haddock
Date: Fri, 26 Dec 2025 11:09:28 +0000
Message-ID: <474305.patch.34d0c0cef5e3@nixpkgs.nixlore.dev>
In-Reply-To: <474305@nixpkgs.nixlore.dev>
References: <474305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474305/commits/34d0c0cef5e3a3307653159018727ea32d8bde30
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 5cebe4aec5d0..4ff85fe5d540 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -805,6 +805,7 @@ lib.fix (
             ${optionalString doHoogle "--hoogle"} \
             ${optionalString doHaddockQuickjump "--quickjump"} \
             ${optionalString (isLibrary && hyperlinkSource) "--hyperlink-source"} \
+            ${optionalString enableParallelBuilding "--haddock-option=-j$NIX_BUILD_CORES"} \
             ${lib.concatStringsSep " " haddockFlags}
         ''}
         runHook postHaddock
