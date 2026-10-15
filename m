From: "Eamon Caton" <eamon@cy2sec.comm.eng.osaka-u.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isabelle-components.isabelle-linter: bring isabelle-linter in-sync with nixpkgs' isabelle and add tests
Date: Thu, 15 Oct 2026 12:32:31 +0000
Message-ID: <574437.patch.99ef60efece5@nixpkgs.nixlore.dev>
In-Reply-To: <574437@nixpkgs.nixlore.dev>
References: <574437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574437/commits/99ef60efece5363d3cf72e69cd879c34819f3802
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../isabelle-linter-command-range.patch       | 11 ++++
 .../isabelle/components/isabelle-linter.nix   | 16 +++++-
 pkgs/by-name/is/isabelle/package.nix          |  2 +
 pkgs/by-name/is/isabelle/tests/linter.nix     | 57 +++++++++++++++++++
 4 files changed, 83 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelle/components/isabelle-linter-command-range.patch
 create mode 100644 pkgs/by-name/is/isabelle/tests/linter.nix

diff --git a/pkgs/by-name/is/isabelle/components/isabelle-linter-command-range.patch b/pkgs/by-name/is/isabelle/components/isabelle-linter-command-range.patch
new file mode 100644
index 000000000000..06186b19d2bb
--- /dev/null
+++ b/pkgs/by-name/is/isabelle/components/isabelle-linter-command-range.patch
@@ -0,0 +1,11 @@
+--- a/linter_base/src/token_markup.scala
++++ b/linter_base/src/token_markup.scala
+@@ -114,6 +114,8 @@
+               val span = Command_Span.Span(Command_Span.Ignored_Span, trees.flatMap(map_tokens))
+               reduce(
+                 start + XML.text_length(trees), body1.drop(trees.length - 1), res :+ (span, start))
++            case XML.Elem(Markup(Markup.COMMAND_RANGE, _), trees) =>
++              reduce(start, trees ::: body1, res)
+             case t =>
+               find_span(t) match {
+               case Some(arg) if XML.content(t) == arg.name =>
diff --git a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
index f87f2603f36a..a56e6788a416 100644
--- a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
+++ b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
@@ -7,15 +7,21 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "isabelle-linter";
-  version = "2025-1-1.0.0";
+  version = "2025-2-1.0.0";
 
   src = fetchFromGitHub {
     owner = "isabelle-prover";
     repo = "isabelle-linter";
-    rev = "Isabelle2025-1-v1.0.0";
-    hash = "sha256-4J1lEvBNlfZudEEqsU3zOUewKSC4xZ3HTZGwgJCf9kc=";
+    rev = "Isabelle2025-2-v1.0.0";
+    hash = "sha256-V6Bnxyq/WI6U0sVBHA/vFOI0U3Vd5/GLCxbeWVitm8I=";
   };
 
+  patches = [
+    # Isabelle2025-2 wraps markup in command_range; without the patch then the
+    # commands are ignored span and `isabelle lint` doesn't print anything
+    ./isabelle-linter-command-range.patch
+  ];
+
   nativeBuildInputs = [ isabelle ];
 
   buildPhase = ''
@@ -30,6 +36,10 @@ stdenvNoCC.mkDerivation rec {
     cp -r * $dir/
   '';
 
+  passthru.tests = {
+    inherit (isabelle.tests) linter;
+  };
+
   meta = {
     description = "Linter component for Isabelle";
     homepage = "https://github.com/isabelle-prover/isabelle-linter";
diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 7f2053965fa8..112dbfc00805 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  callPackage,
   fetchurl,
   fetchFromGitHub,
   gcc14Stdenv,
@@ -360,6 +361,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   passthru = {
+    tests.linter = callPackage ./tests/linter.nix { isabelle = finalAttrs.finalPackage; };
     vampire = vampire';
     polyml = polyml';
     cvc5 = cvc5';
diff --git a/pkgs/by-name/is/isabelle/tests/linter.nix b/pkgs/by-name/is/isabelle/tests/linter.nix
new file mode 100644
index 000000000000..15a170be393e
--- /dev/null
+++ b/pkgs/by-name/is/isabelle/tests/linter.nix
@@ -0,0 +1,57 @@
+# Tests the linter by giving a known bad example and expects the linter to report it else
+# something's gone awry
+{
+  runCommand,
+  isabelle,
+  writableTmpDirAsHomeHook,
+}:
+let
+  isabelle' = isabelle.withComponents (c: [ c.isabelle-linter ]);
+in
+runCommand "isabelle-linter-test-${isabelle.version}"
+  {
+    nativeBuildInputs = [
+      isabelle'
+      writableTmpDirAsHomeHook
+    ];
+  }
+  ''
+    mkdir -p "$HOME/.isabelle/etc"
+    echo 'ISABELLE_TMP_PREFIX="$TMPDIR/isabelle"' > "$HOME/.isabelle/etc/settings"
+
+    # Isabelle runs poly in a new session, and it seems it can sometimes get orphaned and never cleaned
+    # up (at least on Darwin)
+    mkdir thy
+    cd thy
+    cat > ROOT <<'EOF'
+    session Lint_Test = HOL +
+      theories Test
+    EOF
+    cat > Test.thy <<'EOF'
+    theory Test imports Main begin
+
+    lemma [simp]: "True" by simp
+
+    end
+    EOF
+
+    lint_status=0
+    isabelle lint -f warn -d . Lint_Test > lint.log 2>&1 || lint_status=$?
+    cat lint.log
+
+    if [ "$lint_status" -eq 124 ] || [ "$lint_status" -eq 137 ]; then
+      echo "isabelle lint timed out" >&2
+    fi
+
+    if ! grep -q global_attribute_on_unnamed_lemma lint.log; then
+      echo "isabelle lint failed to report expected lint" >&2
+      exit 1
+    fi
+
+    if [ "$lint_status" -eq 0 ]; then
+      echo "isabelle lint -f warn reported something but exited with 0" >&2
+      exit 1
+    fi
+
+    cp lint.log $out
+  ''
