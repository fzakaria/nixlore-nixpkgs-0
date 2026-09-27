From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] advi: install man pages and documentation into their outputs
Date: Sun, 27 Sep 2026 09:38:11 +0000
Message-ID: <567406.patch.7b42c9473148@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/7b42c947314877d664d23e0d29b1dfa03fbee5c8
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the man and doc outputs when the package has them, instead of
installing everything into $out. The fixup phase can't merge the
share/doc/advi directory of $out into an existing one of $doc.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 pkgs/by-name/ad/advi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/advi/package.nix b/pkgs/by-name/ad/advi/package.nix
index f844644a8149..5ac2149eb244 100644
--- a/pkgs/by-name/ad/advi/package.nix
+++ b/pkgs/by-name/ad/advi/package.nix
@@ -16,9 +16,9 @@ let
     case "$1 $2" in
       "config var")
         case "$3" in
-          man) echo "$out/share/man";;
+          man) echo "''${man:-$out}/share/man";;
           etc) echo "$out/etc";;
-          doc) echo "$out/share/doc";;
+          doc) echo "''${doc:-$out}/share/doc";;
           share) echo "$out/share";;
           prefix) echo "$out";;
           *) echo "fake-opam does not understand arguments: $@" ; exit 1 ;;
@@ -46,7 +46,7 @@ ocamlPackages.buildDunePackage rec {
   postPatch = ''
     substituteInPlace ./Makefile \
       --replace "\$(DUNE) install \$(DUNEROOT) --display=short" \
-      "\$(DUNE) install \$(DUNEROOT) --prefix $out --docdir $out/share/doc --mandir $out/share/man"
+      "\$(DUNE) install \$(DUNEROOT) --prefix $out --docdir ''${!outputDoc}/share/doc --mandir ''${!outputMan}/share/man"
     substituteInPlace ./src/discover.sh \
       --replace 'gs_path=$(which gs)' 'gs_path=${ghostscriptX}/bin/gs'
   '';
