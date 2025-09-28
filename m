From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.mkDerivation: convert any/all cabal files to unix nls
Date: Sun, 28 Sep 2025 14:33:50 +0000
Message-ID: <446922.patch.99a43f0d371b@nixpkgs.nixlore.dev>
In-Reply-To: <446922@nixpkgs.nixlore.dev>
References: <446922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446922/commits/99a43f0d371b5a4007c423ee92f6d9f0afa235c1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, `pname` SHOULD be the same as the Cabal package name in
Haskell updates, but things work fine without this in many cases (e.g.
when only building executables), so we need to preserve this.

Since Cabal only allows a single .cabal file per directory, we can just
process *.cabal.
---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index d1ef4e81e213..c4ba748515d8 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -607,7 +607,7 @@ lib.fix (
           cp ${newCabalFile} ${pname}.cabal
         ''
         + lib.optionalString (!dontConvertCabalFileToUnix) ''
-          sed -i '${pname}.cabal' -e 's/\r$//'
+          sed -i -e 's/\r$//' *.cabal
         ''
         + prePatch;
 
