From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] factor: add language string annotations
Date: Fri, 12 Jun 2026 21:02:50 +0000
Message-ID: <531149.patch.adce08459f03@nixpkgs.nixlore.dev>
In-Reply-To: <531149@nixpkgs.nixlore.dev>
References: <531149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531149/commits/adce08459f0358fec9f7f1376935fa1a2635c9b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tree-sitter can highlight these (& more depending on editor setup), &
for the rest of users, it’s still an annotation that helps keep track of
what language we are working in.

(cherry picked from commit 58eddaf709739b3a6d95b835350e7801eb5399f7)
---
 .../factor-lang/mk-factor-application.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
index c68f24018ab8..6daf0e0c585c 100644
--- a/pkgs/development/compilers/factor-lang/mk-factor-application.nix
+++ b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
@@ -31,7 +31,7 @@ in
     extraPaths ? [ ],
     # Extra vocabularies needed by this application
     extraVocabs ? [ ],
-    deployScriptText ? ''
+    deployScriptText ? /* factor */ ''
       USING: command-line io io.backend io.pathnames kernel namespaces sequences
       tools.deploy tools.deploy.config tools.deploy.backend vocabs.loader ;
 
@@ -91,7 +91,7 @@ in
     buildInputs = (lib.optional enableUI gdk-pixbuf) ++ attrs.buildInputs or [ ];
 
     buildPhase =
-      attrs.buildPhase or ''
+      attrs.buildPhase or /* bash */ ''
         runHook preBuild
         vocabBaseName=$(basename "$vocabName")
         mkdir -p "$out/lib/factor" "$TMPDIR/.cache"
@@ -105,11 +105,11 @@ in
     __structuredAttrs = true;
 
     installPhase =
-      attrs.installPhase or (
-        ''
+      attrs.installPhase or
+        /* bash */ ''
           runHook preInstall
         ''
-        + (lib.optionalString finalAttrs.enableUI ''
+        + (lib.optionalString finalAttrs.enableUI /* bash */ ''
           # Set Gdk pixbuf loaders file to the one from the build dependencies here
           unset GDK_PIXBUF_MODULE_FILE
           # Defined in gdk-pixbuf setup hook
@@ -117,10 +117,10 @@ in
           appendToVar makeWrapperArgs --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
           appendToVar makeWrapperArgs --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib
         '')
-        + (lib.optionalString (wrapped-factor.runtimeLibs != [ ])) ''
+        + (lib.optionalString (wrapped-factor.runtimeLibs != [ ])) /* bash */ ''
           appendToVar makeWrapperArgs --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath wrapped-factor.runtimeLibs}"
         ''
-        + ''
+        + /* bash */ ''
           mkdir -p "$out/bin"
           makeWrapper "$out/lib/factor/$vocabBaseName/$vocabBaseName" \
             "$out/bin/$binName" \
