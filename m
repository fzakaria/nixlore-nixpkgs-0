From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] isabelle-components.isabelle-linter: 2025-2-1.0.0 -> 2026-1.0.0
Date: Wed, 28 Oct 2026 10:17:09 +0000
Message-ID: <579996.patch.a7c956040679@nixpkgs.nixlore.dev>
In-Reply-To: <579996@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996/commits/a7c9560406798e4e2db0082426c4a52f86be5a4a
X-GitHub-Login: jvanbruegge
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
index 3941a0d78033..de0b51b1901d 100644
--- a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
+++ b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
@@ -5,23 +5,17 @@
   isabelle,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "isabelle-linter";
-  version = "2025-2-1.0.0";
+  version = "2026-1.0.0";
 
   src = fetchFromGitHub {
     owner = "isabelle-prover";
     repo = "isabelle-linter";
-    rev = "Isabelle2025-2-v1.0.0";
-    hash = "sha256-V6Bnxyq/WI6U0sVBHA/vFOI0U3Vd5/GLCxbeWVitm8I=";
+    rev = "Isabelle2026-v1.0.0";
+    hash = "sha256-9VDmFGtKSDN5nGlEmFMGPL7CvR4Dh9d15EDcHmNZSRY=";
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
