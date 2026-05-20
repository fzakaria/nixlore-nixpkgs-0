From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] factor: add language string annotations
Date: Wed, 20 May 2026 08:15:16 +0000
Message-ID: <522173.patch.0ee62943a54d@nixpkgs.nixlore.dev>
In-Reply-To: <522173@nixpkgs.nixlore.dev>
References: <522173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522173/commits/0ee62943a54dc4a36ad5c201dd9876b0a8600d14
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tree-sitter can highlight these (& more depending on editor setup), &
for the rest of users, it’s still an annotation that helps keep track of
what language we are working in.
---
 .../factor-lang/mk-factor-application.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
index fd05e241e9e5..ff3b457a3623 100644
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
