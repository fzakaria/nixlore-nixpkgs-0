From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-output-monitor: 2.1.8 -> 2.2.0
Date: Tue, 28 Jul 2026 23:08:58 +0000
Message-ID: <546867.patch.c2403b24a3e2@nixpkgs.nixlore.dev>
In-Reply-To: <546867@nixpkgs.nixlore.dev>
References: <546867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546867/commits/c2403b24a3e2e31914900b533700304e7d6ec06b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://code.maralorn.de/maralorn/nix-output-monitor/releases/tag/v2.2.0
(cherry picked from commit 6887e079fa57c80ff0fe0c8c8fc33a95c30bff48)
---
 .../nix-output-monitor/generated-package.nix  | 23 +++++++++----------
 .../by-name/ni/nix-output-monitor/package.nix |  5 +++-
 pkgs/by-name/ni/nix-output-monitor/update.sh  |  1 +
 3 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ni/nix-output-monitor/generated-package.nix b/pkgs/by-name/ni/nix-output-monitor/generated-package.nix
index d4875a9f860e..438a0182c675 100644
--- a/pkgs/by-name/ni/nix-output-monitor/generated-package.nix
+++ b/pkgs/by-name/ni/nix-output-monitor/generated-package.nix
@@ -10,14 +10,15 @@
   cassava,
   containers,
   directory,
+  doctest-parallel,
   extra,
   fetchzip,
   filelock,
   filepath,
+  fsnotify,
   hermes-json,
   HUnit,
   lib,
-  MemoTrie,
   nix-derivation,
   optics,
   random,
@@ -27,7 +28,6 @@
   stm,
   streamly-core,
   strict,
-  strict-types,
   terminal-size,
   text,
   time,
@@ -38,11 +38,12 @@
 }:
 mkDerivation {
   pname = "nix-output-monitor";
-  version = "2.1.8";
+  version = "2.2.0";
   src = fetchzip {
-    url = "https://code.maralorn.de/maralorn/nix-output-monitor/archive/v2.1.8.tar.gz";
-    sha256 = "09zpz9dbllaqngkg6hz0vl4sx3kbvlp4cdk6lqa0kgszrwsdwl9r";
+    url = "https://code.maralorn.de/maralorn/nix-output-monitor/archive/v2.2.0.tar.gz";
+    sha256 = "14qlawcwi4zq586rq75msxh19nkwh3zigzl41g7gdj7fzg030rnl";
   };
+  postUnpack = "sourceRoot+=/nix-output-monitor; echo source root reset to $sourceRoot";
   isLibrary = true;
   isExecutable = true;
   libraryHaskellDepends = [
@@ -57,8 +58,8 @@ mkDerivation {
     extra
     filelock
     filepath
+    fsnotify
     hermes-json
-    MemoTrie
     nix-derivation
     optics
     relude
@@ -67,7 +68,6 @@ mkDerivation {
     stm
     streamly-core
     strict
-    strict-types
     terminal-size
     text
     time
@@ -86,8 +86,8 @@ mkDerivation {
     extra
     filelock
     filepath
+    fsnotify
     hermes-json
-    MemoTrie
     nix-derivation
     optics
     relude
@@ -96,7 +96,6 @@ mkDerivation {
     stm
     streamly-core
     strict
-    strict-types
     terminal-size
     text
     time
@@ -114,12 +113,13 @@ mkDerivation {
     cassava
     containers
     directory
+    doctest-parallel
     extra
     filelock
     filepath
+    fsnotify
     hermes-json
     HUnit
-    MemoTrie
     nix-derivation
     optics
     random
@@ -129,7 +129,6 @@ mkDerivation {
     stm
     streamly-core
     strict
-    strict-types
     terminal-size
     text
     time
@@ -139,7 +138,7 @@ mkDerivation {
   ];
   homepage = "https://code.maralorn.de/maralorn/nix-output-monitor";
   description = "Processes output of Nix commands to show helpful and pretty information";
-  license = lib.licenses.agpl3Plus;
+  license = lib.meta.getLicenseFromSpdxId "EUPL-1.2";
   mainProgram = "nom";
   maintainers = [ lib.maintainers.maralorn ];
 }
diff --git a/pkgs/by-name/ni/nix-output-monitor/package.nix b/pkgs/by-name/ni/nix-output-monitor/package.nix
index c50be7ede2a1..f6f4dda17d45 100644
--- a/pkgs/by-name/ni/nix-output-monitor/package.nix
+++ b/pkgs/by-name/ni/nix-output-monitor/package.nix
@@ -12,7 +12,10 @@ let
 
     # nom has unit-tests and golden-tests
     # golden-tests call nix and thus can’t be run in a nix build.
-    testTargets = [ "unit-tests" ];
+    testTargets = [
+      "unit-tests"
+      "doc-tests"
+    ];
 
     buildTools = [ installShellFiles ];
     postInstall = ''
diff --git a/pkgs/by-name/ni/nix-output-monitor/update.sh b/pkgs/by-name/ni/nix-output-monitor/update.sh
index 71f4e2634fd7..5a9de6fff542 100755
--- a/pkgs/by-name/ni/nix-output-monitor/update.sh
+++ b/pkgs/by-name/ni/nix-output-monitor/update.sh
@@ -25,6 +25,7 @@ EOF
 cabal2nix \
   --maintainer maralorn \
   "https://code.maralorn.de/maralorn/nix-output-monitor/archive/${new_version}.tar.gz" \
+  --subpath nix-output-monitor \
   >> "$derivation_file"
 
 nixfmt "$derivation_file"
