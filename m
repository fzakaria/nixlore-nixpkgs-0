From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] haskellPackages.mkDerivation: avoid sed-ing missing file
Date: Wed, 25 Nov 2026 06:29:48 +0000
Message-ID: <592855.patch.ef0c537b5572@nixpkgs.nixlore.dev>
In-Reply-To: <592855@nixpkgs.nixlore.dev>
References: <592855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592855/commits/ef0c537b5572221e4368e590ceb969e418bd8721
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses https://github.com/NixOS/nixpkgs/pull/446922#issuecomment-4645499882.
It is probably less confusing to handle multiple cabal files even
though Cabal only allows one per directory.

(cherry picked from commit 1daa01865357011e54d590d8df48bdf4691905af)
---
 pkgs/development/haskell-modules/generic-builder.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index c7d680c776af..8e9cbc533f30 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -688,7 +688,12 @@ lib.fix (
         # cabal2nix-generated expressions run hpack not until prePatch to create
         # the .cabal file (if necessary)
         + lib.optionalString (!dontConvertCabalFileToUnix) ''
-          sed -i -e 's/\r$//' *.cabal
+          echo -n 'Converting the following .cabal files to UNIX line endings: '
+          for cabalFile in *.cabal; do
+            echo -n "$cabalFile"
+            sed -i -e 's/\r$//' "$cabalFile"
+          done
+          echo ""
         '';
 
       postPatch =
