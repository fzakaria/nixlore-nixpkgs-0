From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] tests.stdenv: fix remaining patch-shebangs tests
Date: Mon, 12 Jan 2026 12:18:46 +0000
Message-ID: <479322.patch.3b2053bc5e28@nixpkgs.nixlore.dev>
In-Reply-To: <479322@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322/commits/3b2053bc5e285c1292a4611c1a4b53f612a3ebcb
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/bash/common.nix   |  1 +
 pkgs/test/stdenv/patch-shebangs.nix           | 28 +++++++++++++------
 2 files changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/common.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/common.nix
index 5746075ff687..f161c42dc2ba 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/common.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/common.nix
@@ -6,5 +6,6 @@
     license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.minimal-bootstrap ];
     platforms = lib.platforms.unix;
+    mainProgram = "bash";
   };
 }
diff --git a/pkgs/test/stdenv/patch-shebangs.nix b/pkgs/test/stdenv/patch-shebangs.nix
index 86dcdec451fb..487d144e7733 100644
--- a/pkgs/test/stdenv/patch-shebangs.nix
+++ b/pkgs/test/stdenv/patch-shebangs.nix
@@ -117,9 +117,13 @@ let
       (derivation {
         name = "read-only-script";
         system = stdenv.buildPlatform.system;
-        builder = "${earlyBash}/bin/bash";
+        builder = lib.getExe earlyBash;
         initialPath = [
+          earlyBash
           earlyCoreutils
+          earlyDiffutils
+          earlyFindutils
+          earlySed
         ];
         strictDeps = false;
         args = [
@@ -135,7 +139,7 @@ let
             patchShebangs $out/bin/test
           ''
         ];
-        assertion = "grep '^#!${stdenv.shell}' $out/bin/test > /dev/null";
+        assertion = "grep '^#!${lib.getExe earlyBash}' $out/bin/test > /dev/null";
       })
       // {
         meta = { };
@@ -145,9 +149,12 @@ let
       (derivation {
         name = "preserves-read-only";
         system = stdenv.buildPlatform.system;
-        builder = "${earlyBash}/bin/bash";
+        builder = lib.getExe earlyBash;
         initialPath = [
+          earlyBash
           earlyCoreutils
+          earlyFindutils
+          earlySed
         ];
         strictDeps = false;
         args = [
@@ -169,7 +176,7 @@ let
             fi
           ''
         ];
-        assertion = "grep '^#!${stdenv.shell}' $out/bin/test > /dev/null";
+        assertion = "grep '^#!${lib.getExe earlyBash}' $out/bin/test > /dev/null";
       })
       // {
         meta = { };
@@ -180,9 +187,13 @@ let
       (derivation {
         name = "preserves-timestamp";
         system = stdenv.buildPlatform.system;
-        builder = "${earlyBash}/bin/bash";
+        builder = lib.getExe earlyBash;
         initialPath = [
+          earlyBash
           earlyCoreutils
+          earlyDiffutils
+          earlyFindutils
+          earlySed
         ];
         strictDeps = false;
         args = [
@@ -206,7 +217,7 @@ let
             fi
           ''
         ];
-        assertion = "grep '^#!${stdenv.shell}' $out/bin/test > /dev/null";
+        assertion = "grep '^#!${lib.getExe earlyBash}' $out/bin/test > /dev/null";
       })
       // {
         meta = { };
@@ -216,8 +227,9 @@ let
       (derivation {
         name = "preserves-binary-data";
         system = stdenv.buildPlatform.system;
-        builder = "${earlyBash}/bin/bash";
+        builder = lib.getExe earlyBash;
         initialPath = [
+          earlyBash
           earlyCoreutils
           earlyDiffutils
           earlyFindutils
@@ -247,7 +259,7 @@ let
             fi
           ''
         ];
-        assertion = "grep '^#!${stdenv.shell}' $out/bin/test > /dev/null";
+        assertion = "grep '^#!${lib.getExe earlyBash}' $out/bin/test > /dev/null";
       })
       // {
         meta = { };
