From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nix-prefetch-scripts: remove stdenv & use POSIX shell when possible
Date: Sun, 16 Nov 2025 08:23:13 +0000
Message-ID: <462164.patch.3e0ff756ea6f@nixpkgs.nixlore.dev>
In-Reply-To: <462164@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164/commits/3e0ff756ea6f3003b6e9050d6a486483bad17e10
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eliminate the overhead of Bash when it’s not needed
---
 .../nix-prefetch-scripts/default.nix          | 152 +++++++++++-------
 1 file changed, 98 insertions(+), 54 deletions(-)

diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index 579814a3bacf..f01fec4e447e 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -1,9 +1,10 @@
 {
   lib,
-  stdenv,
-  makeWrapper,
+  stdenvNoCC,
+  writeTextFile,
   buildEnv,
   bash,
+  dash,
   breezy,
   cacert,
   coreutils,
@@ -11,8 +12,9 @@
   darcs,
   findutils,
   gawk,
-  gitMinimal,
+  git,
   git-lfs,
+  gnugrep,
   gnused,
   jq,
   mercurial,
@@ -22,32 +24,31 @@
 
 let
   mkPrefetchScript =
-    tool: src: deps:
-    stdenv.mkDerivation {
+    {
+      tool,
+      src,
+      # most of the prefetch scripts are POSIX-compliant, so Bash’s overhead
+      # isn’t required
+      shell ? dash,
+      deps ? [ ],
+    }:
+    writeTextFile {
       name = "nix-prefetch-${tool}";
-
-      strictDeps = true;
-      nativeBuildInputs = [ makeWrapper ];
-      buildInputs = [ bash ];
-
-      dontUnpack = true;
-
-      installPhase = ''
-        install -vD ${src} $out/bin/$name;
-        wrapProgram $out/bin/$name \
-          --prefix PATH : ${
-            lib.makeBinPath (
-              deps
-              ++ [
-                coreutils
-                gnused
-              ]
-            )
-          } \
-          --set HOME /homeless-shelter
+      executable = true;
+      destination = "/bin/nix-prefetch-${tool}";
+      text = /* sh */ ''
+        #!${lib.getExe shell}
+        set -eu
+        export PATH="${lib.makeBinPath deps}:$PATH"
+        export HOME="/homeless-shelter"
+        exec ${src} "$@"
       '';
 
-      preferLocalBuild = true;
+      checkPhase = /* sh */ ''
+        runHook preCheck
+        ${stdenvNoCC.shellDryRun} "$target"
+        runHook postCheck
+      '';
 
       meta = {
         description = "Script used to obtain source hashes for fetch${tool}";
@@ -61,34 +62,77 @@ rec {
   # No explicit dependency on Nix, as these can be used inside builders,
   # and thus will cause dependency loops. When used _outside_ builders,
   # we expect people to have a Nix implementation available ambiently.
-  nix-prefetch-bzr = mkPrefetchScript "bzr" ../../../build-support/fetchbzr/nix-prefetch-bzr [
-    breezy
-  ];
-  nix-prefetch-cvs = mkPrefetchScript "cvs" ../../../build-support/fetchcvs/nix-prefetch-cvs [ cvs ];
-  nix-prefetch-darcs = mkPrefetchScript "darcs" ../../../build-support/fetchdarcs/nix-prefetch-darcs [
-    darcs
-    cacert
-    gawk
-    jq
-  ];
-  nix-prefetch-git = mkPrefetchScript "git" ../../../build-support/fetchgit/nix-prefetch-git [
-    findutils
-    gawk
-    gitMinimal
-    git-lfs
-  ];
-  nix-prefetch-hg = mkPrefetchScript "hg" ../../../build-support/fetchhg/nix-prefetch-hg [
-    mercurial
-  ];
-  nix-prefetch-svn = mkPrefetchScript "svn" ../../../build-support/fetchsvn/nix-prefetch-svn [
-    subversion
-  ];
-  nix-prefetch-pijul = mkPrefetchScript "pijul" ../../../build-support/fetchpijul/nix-prefetch-pijul [
-    gawk
-    pijul
-    cacert
-    jq
-  ];
+  nix-prefetch-bzr = mkPrefetchScript {
+    tool = "bzr";
+    src = ../../../build-support/fetchbzr/nix-prefetch-bzr;
+    deps = [
+      breezy
+      coreutils
+      gnused
+    ];
+  };
+  nix-prefetch-cvs = mkPrefetchScript {
+    tool = "cvs";
+    src = ../../../build-support/fetchcvs/nix-prefetch-cvs;
+    deps = [
+      coreutils
+      cvs
+    ];
+  };
+  nix-prefetch-darcs = mkPrefetchScript {
+    tool = "darcs";
+    src = ../../../build-support/fetchdarcs/nix-prefetch-darcs;
+    deps = [
+      cacert
+      coreutils
+      darcs
+      gawk
+      jq
+    ];
+  };
+  nix-prefetch-git = mkPrefetchScript {
+    tool = "git";
+    src = ../../../build-support/fetchgit/nix-prefetch-git;
+    shell = bash;
+    deps = [
+      coreutils
+      findutils
+      gawk
+      git
+      git-lfs
+      gnused
+    ];
+  };
+  nix-prefetch-hg = mkPrefetchScript {
+    tool = "hg";
+    src = ../../../build-support/fetchhg/nix-prefetch-hg;
+    shell = bash;
+    deps = [
+      coreutils
+      mercurial
+    ];
+  };
+  nix-prefetch-svn = mkPrefetchScript {
+    tool = "svn";
+    src = ../../../build-support/fetchsvn/nix-prefetch-svn;
+    deps = [
+      coreutils
+      gnugrep
+      gnused
+      subversion
+    ];
+  };
+  nix-prefetch-pijul = mkPrefetchScript {
+    tool = "pijul";
+    src = ../../../build-support/fetchpijul/nix-prefetch-pijul;
+    deps = [
+      coreutils
+      gawk
+      pijul
+      cacert
+      jq
+    ];
+  };
 
   nix-prefetch-scripts = buildEnv {
     name = "nix-prefetch-scripts";
