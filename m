From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/62] isabelleComponents: rename from isabelle-components
Date: Sun, 27 Sep 2026 12:05:02 +0000
Message-ID: <567461.patch.baba9adb3275@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/baba9adb327550b7e0e1366c0c65781aaac98a03
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also move from a top-level callPackage to by-name
---
 .../is/isabelle/components/default.nix        |  5 --
 .../isabelle-linter-command-range.patch       | 11 ----
 .../isabelle/components/isabelle-linter.nix   | 50 -------------------
 pkgs/by-name/is/isabelle/package.nix          |  4 +-
 .../is/isabelleComponents/components.nix      |  5 ++
 .../isabelle-linter/default.nix               | 50 +++++++++++++++++++
 .../isabelle-linter-command-range.patch       | 11 ++++
 .../by-name/is/isabelleComponents/package.nix |  3 ++
 pkgs/top-level/all-packages.nix               |  2 -
 9 files changed, 71 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/is/isabelle/components/default.nix
 delete mode 100644 pkgs/by-name/is/isabelle/components/isabelle-linter-command-range.patch
 delete mode 100644 pkgs/by-name/is/isabelle/components/isabelle-linter.nix
 create mode 100644 pkgs/by-name/is/isabelleComponents/components.nix
 create mode 100644 pkgs/by-name/is/isabelleComponents/isabelle-linter/default.nix
 create mode 100644 pkgs/by-name/is/isabelleComponents/isabelle-linter/isabelle-linter-command-range.patch
 create mode 100644 pkgs/by-name/is/isabelleComponents/package.nix

diff --git a/pkgs/by-name/is/isabelle/components/default.nix b/pkgs/by-name/is/isabelle/components/default.nix
deleted file mode 100644
index 4bd6ff6c47da..000000000000
--- a/pkgs/by-name/is/isabelle/components/default.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ callPackage }:
-
-{
-  isabelle-linter = callPackage ./isabelle-linter.nix { };
-}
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
deleted file mode 100644
index a56e6788a416..000000000000
--- a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchFromGitHub,
-  isabelle,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "isabelle-linter";
-  version = "2025-2-1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "isabelle-prover";
-    repo = "isabelle-linter";
-    rev = "Isabelle2025-2-v1.0.0";
-    hash = "sha256-V6Bnxyq/WI6U0sVBHA/vFOI0U3Vd5/GLCxbeWVitm8I=";
-  };
-
-  patches = [
-    # Isabelle2025-2 wraps markup in command_range; without the patch then the
-    # commands are ignored span and `isabelle lint` doesn't print anything
-    ./isabelle-linter-command-range.patch
-  ];
-
-  nativeBuildInputs = [ isabelle ];
-
-  buildPhase = ''
-    export HOME=$TMP
-    isabelle components -u $(pwd)
-    isabelle scala_build
-  '';
-
-  installPhase = ''
-    dir=$out/Isabelle${isabelle.version}/contrib/${pname}-${version}
-    mkdir -p $dir
-    cp -r * $dir/
-  '';
-
-  passthru.tests = {
-    inherit (isabelle.tests) linter;
-  };
-
-  meta = {
-    description = "Linter component for Isabelle";
-    homepage = "https://github.com/isabelle-prover/isabelle-linter";
-    maintainers = with lib.maintainers; [ jvanbruegge ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index b0b785701fa6..441a5da95958 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -23,7 +23,7 @@
   makeDesktopItem,
   copyDesktopItems,
   desktopToDarwinBundle,
-  isabelle-components,
+  isabelleComponents,
   symlinkJoin,
   fetchhg,
   electron,
@@ -365,7 +365,7 @@ stdenv.mkDerivation (finalAttrs: {
       let
         isabelle = finalAttrs.finalPackage;
         base = "$out/${isabelle.dirname}";
-        components = f isabelle-components;
+        components = f isabelleComponents;
       in
       symlinkJoin {
         name = "isabelle-with-components-${isabelle.version}";
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
new file mode 100644
index 000000000000..6302e6ade2ba
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -0,0 +1,5 @@
+{ lib, newScope }:
+
+lib.makeScope newScope (self: {
+  isabelle-linter = self.callPackage ./isabelle-linter { };
+})
diff --git a/pkgs/by-name/is/isabelleComponents/isabelle-linter/default.nix b/pkgs/by-name/is/isabelleComponents/isabelle-linter/default.nix
new file mode 100644
index 000000000000..a56e6788a416
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/isabelle-linter/default.nix
@@ -0,0 +1,50 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+  isabelle,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "isabelle-linter";
+  version = "2025-2-1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "isabelle-prover";
+    repo = "isabelle-linter";
+    rev = "Isabelle2025-2-v1.0.0";
+    hash = "sha256-V6Bnxyq/WI6U0sVBHA/vFOI0U3Vd5/GLCxbeWVitm8I=";
+  };
+
+  patches = [
+    # Isabelle2025-2 wraps markup in command_range; without the patch then the
+    # commands are ignored span and `isabelle lint` doesn't print anything
+    ./isabelle-linter-command-range.patch
+  ];
+
+  nativeBuildInputs = [ isabelle ];
+
+  buildPhase = ''
+    export HOME=$TMP
+    isabelle components -u $(pwd)
+    isabelle scala_build
+  '';
+
+  installPhase = ''
+    dir=$out/Isabelle${isabelle.version}/contrib/${pname}-${version}
+    mkdir -p $dir
+    cp -r * $dir/
+  '';
+
+  passthru.tests = {
+    inherit (isabelle.tests) linter;
+  };
+
+  meta = {
+    description = "Linter component for Isabelle";
+    homepage = "https://github.com/isabelle-prover/isabelle-linter";
+    maintainers = with lib.maintainers; [ jvanbruegge ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/is/isabelleComponents/isabelle-linter/isabelle-linter-command-range.patch b/pkgs/by-name/is/isabelleComponents/isabelle-linter/isabelle-linter-command-range.patch
new file mode 100644
index 000000000000..06186b19d2bb
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/isabelle-linter/isabelle-linter-command-range.patch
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
diff --git a/pkgs/by-name/is/isabelleComponents/package.nix b/pkgs/by-name/is/isabelleComponents/package.nix
new file mode 100644
index 000000000000..d207bfb865d9
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/package.nix
@@ -0,0 +1,3 @@
+{ lib, callPackage }:
+
+lib.recurseIntoAttrs (callPackage ./components.nix { })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2863dfb8e605..08d682af6c8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9879,8 +9879,6 @@ with pkgs;
     enableUnfree = true;
   };
 
-  isabelle-components = recurseIntoAttrs (callPackage ../by-name/is/isabelle/components { });
-
   lean3 = lean;
 
   leo2 = callPackage ../applications/science/logic/leo2 {
