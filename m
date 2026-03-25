From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: Remove amesgen from maintainers, take over some
Date: Wed, 25 Mar 2026 14:53:24 +0000
Message-ID: <503400.patch.ef7eb32648aa@nixpkgs.nixlore.dev>
In-Reply-To: <503400@nixpkgs.nixlore.dev>
References: <503400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503400/commits/ef7eb32648aa1aff018aa3dd1611c4e28b5582a8
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

amesgen passed away in late 2025:

    https://www.tweag.io/blog/2025-12-16-in-memoriam-amesgen/

Condolences to their family and friends.

This patch removes them from the meta.maintainers of packages.
I take over some of the packages they maintained, where I feel
qualified.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/programs/bazecor.nix                | 2 --
 pkgs/by-name/ba/bazecor/package.nix               | 1 -
 pkgs/by-name/cb/cbor-diag/package.nix             | 1 -
 pkgs/by-name/cd/cddl/package.nix                  | 1 -
 pkgs/by-name/cd/cddlc/package.nix                 | 1 -
 pkgs/by-name/di/diffnav/package.nix               | 1 -
 pkgs/by-name/gh/gh-actions-cache/package.nix      | 2 +-
 pkgs/by-name/gh/gh-dash/package.nix               | 2 +-
 pkgs/by-name/gh/gh-markdown-preview/package.nix   | 2 +-
 pkgs/by-name/la/latte-integrale/package.nix       | 1 -
 pkgs/by-name/sc/scriv/package.nix                 | 2 +-
 pkgs/by-name/ta/tandem-aligner/package.nix        | 2 +-
 pkgs/by-name/wi/wizer/package.nix                 | 1 -
 pkgs/development/python-modules/pygsl/default.nix | 2 +-
 14 files changed, 6 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/programs/bazecor.nix b/nixos/modules/programs/bazecor.nix
index 97f7f685d22c..39fc1183ca5e 100644
--- a/nixos/modules/programs/bazecor.nix
+++ b/nixos/modules/programs/bazecor.nix
@@ -9,8 +9,6 @@ let
   cfg = config.programs.bazecor;
 in
 {
-  meta.maintainers = with lib.maintainers; [ amesgen ];
-
   options = {
     programs.bazecor = {
       enable = lib.mkEnableOption "Bazecor, the graphical configurator for Dygma Products";
diff --git a/pkgs/by-name/ba/bazecor/package.nix b/pkgs/by-name/ba/bazecor/package.nix
index 2b9aa00f1d90..4ec255336a61 100644
--- a/pkgs/by-name/ba/bazecor/package.nix
+++ b/pkgs/by-name/ba/bazecor/package.nix
@@ -60,7 +60,6 @@ appimageTools.wrapAppImage {
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      amesgen
       gcleroux
     ];
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/by-name/cb/cbor-diag/package.nix b/pkgs/by-name/cb/cbor-diag/package.nix
index 825f2e1ec8af..baf87893d2f8 100644
--- a/pkgs/by-name/cb/cbor-diag/package.nix
+++ b/pkgs/by-name/cb/cbor-diag/package.nix
@@ -36,7 +36,6 @@ bundlerApp {
     maintainers = with lib.maintainers; [
       fdns
       nicknovitski
-      amesgen
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/cd/cddl/package.nix b/pkgs/by-name/cd/cddl/package.nix
index 94619daa0f1e..8ab1fb91cb43 100644
--- a/pkgs/by-name/cd/cddl/package.nix
+++ b/pkgs/by-name/cd/cddl/package.nix
@@ -39,7 +39,6 @@ bundlerApp {
     maintainers = with lib.maintainers; [
       fdns
       nicknovitski
-      amesgen
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/cd/cddlc/package.nix b/pkgs/by-name/cd/cddlc/package.nix
index e0054ba22ad6..075f392873cc 100644
--- a/pkgs/by-name/cd/cddlc/package.nix
+++ b/pkgs/by-name/cd/cddlc/package.nix
@@ -17,7 +17,6 @@ bundlerApp {
     description = "CDDL conversion utilities";
     homepage = "https://github.com/cabo/cddlc";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ amesgen ];
     platforms = lib.platforms.unix;
     mainProgram = "cddlc";
   };
diff --git a/pkgs/by-name/di/diffnav/package.nix b/pkgs/by-name/di/diffnav/package.nix
index f43507467e09..52b00de0b4cd 100644
--- a/pkgs/by-name/di/diffnav/package.nix
+++ b/pkgs/by-name/di/diffnav/package.nix
@@ -47,7 +47,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/dlvhdr/diffnav";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      amesgen
       matthiasbeyer
     ];
     mainProgram = "diffnav";
diff --git a/pkgs/by-name/gh/gh-actions-cache/package.nix b/pkgs/by-name/gh/gh-actions-cache/package.nix
index c91c5fdfea89..a38af3829e58 100644
--- a/pkgs/by-name/gh/gh-actions-cache/package.nix
+++ b/pkgs/by-name/gh/gh-actions-cache/package.nix
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/actions/gh-actions-cache";
     changelog = "https://github.com/actions/gh-actions-cache/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ amesgen ];
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
     mainProgram = "gh-actions-cache";
   };
 })
diff --git a/pkgs/by-name/gh/gh-dash/package.nix b/pkgs/by-name/gh/gh-dash/package.nix
index 1b0b6a0ca77f..516966b36a56 100644
--- a/pkgs/by-name/gh/gh-dash/package.nix
+++ b/pkgs/by-name/gh/gh-dash/package.nix
@@ -39,7 +39,7 @@ buildGoModule (finalAttrs: {
     description = "Github Cli extension to display a dashboard with pull requests and issues";
     homepage = "https://www.gh-dash.dev";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ amesgen ];
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
     mainProgram = "gh-dash";
   };
 })
diff --git a/pkgs/by-name/gh/gh-markdown-preview/package.nix b/pkgs/by-name/gh/gh-markdown-preview/package.nix
index 41b571dc6381..6bae03997e2b 100644
--- a/pkgs/by-name/gh/gh-markdown-preview/package.nix
+++ b/pkgs/by-name/gh/gh-markdown-preview/package.nix
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/yusukebe/gh-markdown-preview";
     changelog = "https://github.com/yusukebe/gh-markdown-preview/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ amesgen ];
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
     mainProgram = "gh-markdown-preview";
   };
 })
diff --git a/pkgs/by-name/la/latte-integrale/package.nix b/pkgs/by-name/la/latte-integrale/package.nix
index d6f9df4cc1f6..57060b7864e9 100644
--- a/pkgs/by-name/la/latte-integrale/package.nix
+++ b/pkgs/by-name/la/latte-integrale/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Software for counting lattice points and integration over convex polytopes";
     homepage = "https://www.math.ucdavis.edu/~latte/";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ amesgen ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/sc/scriv/package.nix b/pkgs/by-name/sc/scriv/package.nix
index f04aa710ae47..494d97f3fedd 100644
--- a/pkgs/by-name/sc/scriv/package.nix
+++ b/pkgs/by-name/sc/scriv/package.nix
@@ -66,7 +66,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/nedbat/scriv";
     changelog = "https://github.com/nedbat/scriv/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ amesgen ];
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
     mainProgram = "scriv";
   };
 })
diff --git a/pkgs/by-name/ta/tandem-aligner/package.nix b/pkgs/by-name/ta/tandem-aligner/package.nix
index fdfd781a8133..2e9945eb87f9 100644
--- a/pkgs/by-name/ta/tandem-aligner/package.nix
+++ b/pkgs/by-name/ta/tandem-aligner/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/seryrzu/tandem_aligner";
     changelog = "https://github.com/seryrzu/tandem_aligner/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ amesgen ];
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
     platforms = lib.platforms.linux;
     mainProgram = "tandem_aligner";
   };
diff --git a/pkgs/by-name/wi/wizer/package.nix b/pkgs/by-name/wi/wizer/package.nix
index 8414456f5104..b86947223973 100644
--- a/pkgs/by-name/wi/wizer/package.nix
+++ b/pkgs/by-name/wi/wizer/package.nix
@@ -48,7 +48,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       lucperkins
-      amesgen
     ];
   };
 }
diff --git a/pkgs/development/python-modules/pygsl/default.nix b/pkgs/development/python-modules/pygsl/default.nix
index 029d4d55e970..18a34f1ad87c 100644
--- a/pkgs/development/python-modules/pygsl/default.nix
+++ b/pkgs/development/python-modules/pygsl/default.nix
@@ -48,6 +48,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pygsl/pygsl";
     changelog = "https://github.com/pygsl/pygsl/blob/${src.tag}/ChangeLog";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ amesgen ];
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
   };
 }
