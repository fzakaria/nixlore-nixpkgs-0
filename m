From: "david amick" <david@davidamick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal.buildCrystalPackage: fix installCheckPhase glob pattern
Date: Wed, 07 Jan 2026 21:42:48 +0000
Message-ID: <477878.patch.c2ba8dc072db@nixpkgs.nixlore.dev>
In-Reply-To: <477878@nixpkgs.nixlore.dev>
References: <477878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477878/commits/c2ba8dc072dbd5067076e18401e32b88c1a2a746
X-GitHub-Login: snarlysodboxer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installCheckPhase uses `[ $f == $out/bin/*.dwarf ]` to skip .dwarf
files, but when no .dwarf files exist, the glob doesn't expand and bash's
`[` builtin fails with "unary operator expected".

Switch to `[[ ]]` which handles glob patterns correctly without expansion.
---
 pkgs/development/compilers/crystal/build-package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
index 7914b7d7771e..f115cae48916 100644
--- a/pkgs/development/compilers/crystal/build-package.nix
+++ b/pkgs/development/compilers/crystal/build-package.nix
@@ -196,7 +196,7 @@ stdenv.mkDerivation (
     installCheckPhase =
       args.installCheckPhase or ''
         for f in $out/bin/*; do
-          if [ $f == $out/bin/*.dwarf ]; then
+          if [[ $f == *.dwarf ]]; then
             continue
           fi
           $f --help > /dev/null
