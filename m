From: "Eamon Caton" <eamon@cy2sec.comm.eng.osaka-u.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isabelle-components.isabelle-linter: update to latest
Date: Fri, 23 Oct 2026 12:03:52 +0000
Message-ID: <577821.patch.68ead6cf21c7@nixpkgs.nixlore.dev>
In-Reply-To: <577821@nixpkgs.nixlore.dev>
References: <577821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577821/commits/68ead6cf21c739127bedf79599614a4d93eb7727
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../isabelle-linter-command-range.patch        | 11 -----------
 .../is/isabelle/components/isabelle-linter.nix | 18 ++++++------------
 2 files changed, 6 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/by-name/is/isabelle/components/isabelle-linter-command-range.patch

diff --git a/pkgs/by-name/is/isabelle/components/isabelle-linter-command-range.patch b/pkgs/by-name/is/isabelle/components/isabelle-linter-command-range.patch
deleted file mode 100644
index 06186b19d2bb..000000000000
--- a/pkgs/by-name/is/isabelle/components/isabelle-linter-command-range.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/linter_base/src/token_markup.scala
-+++ b/linter_base/src/token_markup.scala
-@@ -114,6 +114,8 @@
-               val span = Command_Span.Span(Command_Span.Ignored_Span, trees.flatMap(map_tokens))
-               reduce(
-                 start + XML.text_length(trees), body1.drop(trees.length - 1), res :+ (span, start))
-+            case XML.Elem(Markup(Markup.COMMAND_RANGE, _), trees) =>
-+              reduce(start, trees ::: body1, res)
-             case t =>
-               find_span(t) match {
-               case Some(arg) if XML.content(t) == arg.name =>
diff --git a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
index 3941a0d78033..daf301cc9d76 100644
--- a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
+++ b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
@@ -5,23 +5,17 @@
   isabelle,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "isabelle-linter";
-  version = "2025-2-1.0.0";
+  version = "2025-2-1.1.0";
 
   src = fetchFromGitHub {
     owner = "isabelle-prover";
     repo = "isabelle-linter";
-    rev = "Isabelle2025-2-v1.0.0";
-    hash = "sha256-V6Bnxyq/WI6U0sVBHA/vFOI0U3Vd5/GLCxbeWVitm8I=";
+    tag = "Isabelle2025-2-v1.1.0";
+    hash = "sha256-OfaISXdjLzg11fcOvikPEDlyWInp0xVwKtJSOiNXyZ0=";
   };
 
-  patches = [
-    # Isabelle2025-2 wraps markup in command_range; without the patch then the
-    # commands are ignored span and `isabelle lint` doesn't print anything
-    ./isabelle-linter-command-range.patch
-  ];
-
   nativeBuildInputs = [ isabelle ];
 
   buildPhase = ''
@@ -31,7 +25,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   installPhase = ''
-    dir=$out/share/Isabelle${isabelle.version}/contrib/${pname}-${version}
+    dir=$out/share/Isabelle${isabelle.version}/contrib/${finalAttrs.pname}-${finalAttrs.version}
     mkdir -p $dir
     cp -r * $dir/
   '';
@@ -47,4 +41,4 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
   };
-}
+})
