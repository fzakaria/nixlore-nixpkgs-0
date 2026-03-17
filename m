From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] auto-multiple-choice: add tex container for texlive.withPackages
Date: Tue, 17 Mar 2026 14:04:01 +0000
Message-ID: <500729.patch.5e0614b93c57@nixpkgs.nixlore.dev>
In-Reply-To: <500729@nixpkgs.nixlore.dev>
References: <500729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500729/commits/5e0614b93c5706abc4378d49ecabbb0b2c2f4ef9
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/auto-multiple-choice/package.nix        | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
index 84bb01ed7a04..9c754efdfb61 100644
--- a/pkgs/by-name/au/auto-multiple-choice/package.nix
+++ b/pkgs/by-name/au/auto-multiple-choice/package.nix
@@ -63,6 +63,13 @@ stdenv.mkDerivation (finalAttrs: {
   # There's only the Makefile
   dontConfigure = true;
 
+  outputs = [
+    "out"
+    "man"
+    "tex"
+    "texdoc"
+  ];
+
   makeFlags = [
     "PERLPATH=${perlWithPackages}/bin/perl"
     # We *need* to set DESTDIR as empty and use absolute paths below,
@@ -74,8 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
     "BINDIR=${placeholder "out"}/bin"
     "PERLDIR=${placeholder "out"}/share/perl5"
     "MODSDIR=${placeholder "out"}/lib"
-    "TEXDIR=${placeholder "out"}/tex/latex/" # what texlive.combine expects
-    "TEXDOCDIR=${placeholder "out"}/share/doc/texmf/" # TODO where to put this?
+    "TEXDIR=${placeholder "tex"}/tex/latex/auto-multiple-choice/" # what texlive.withPackages expects
+    "TEXDOCDIR=${placeholder "texdoc"}/doc/latex/auto-multiple-choice/"
     "MAN1DIR=${placeholder "out"}/share/man/man1"
     "DESKTOPDIR=${placeholder "out"}/share/applications"
     "METAINFODIR=${placeholder "out"}/share/metainfo"
@@ -109,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
         netpbm
       ]
     } \
-    --set TEXINPUTS ".:$out/tex/latex:"
+    --set TEXINPUTS ".:$tex/tex/latex:"
   '';
 
   nativeBuildInputs = [
@@ -161,10 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
       …
       environment.systemPackages = with pkgs; [
         auto-multiple-choice
-        (texlive.combine {
-          inherit (pkgs.texlive) scheme-full;
-          inherit auto-multiple-choice;
-        })
+        (texliveFull.withPackages (_: [auto-multiple-choice.tex]))
       ];
       </screen>
 
