From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.mkDerivation: convert .cabal file after prePatch
Date: Sun, 28 Sep 2025 14:33:52 +0000
Message-ID: <446922.patch.21d7a75ab7f7@nixpkgs.nixlore.dev>
In-Reply-To: <446922@nixpkgs.nixlore.dev>
References: <446922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446922/commits/21d7a75ab7f7c2d8cd508c9c62a3ea49bf7940ee
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cabal2nix emits prePatch = "hpack" for packages that need it, so the
.cabal file may not exist before prePatch.
---
 pkgs/development/haskell-modules/generic-builder.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 31634958f546..6767cfa7af50 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -606,10 +606,13 @@ lib.fix (
           echo "Replace Cabal file with edited version from ${newCabalFileUrl}."
           cp ${newCabalFile} ${pname}.cabal
         ''
+        + prePatch
+        + "\n"
+        # cabal2nix-generated expressions run hpack not until prePatch to create
+        # the .cabal file (if necessary)
         + lib.optionalString (!dontConvertCabalFileToUnix) ''
           sed -i -e 's/\r$//' *.cabal
-        ''
-        + prePatch;
+        '';
 
       postPatch =
         optionalString jailbreak ''
