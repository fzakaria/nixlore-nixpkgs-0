From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.mkDerivation: avoid sed-ing missing file
Date: Tue, 09 Jun 2026 12:10:55 +0000
Message-ID: <529907.patch.1daa01865357@nixpkgs.nixlore.dev>
In-Reply-To: <529907@nixpkgs.nixlore.dev>
References: <529907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529907/commits/1daa01865357011e54d590d8df48bdf4691905af
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses https://github.com/NixOS/nixpkgs/pull/446922#issuecomment-4645499882.
It is probably less confusing to handle multiple cabal files even
though Cabal only allows one per directory.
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
