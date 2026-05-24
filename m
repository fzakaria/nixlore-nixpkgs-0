From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] texlive.withPackages: add withDocs, withSources to default attributes
Date: Sun, 24 May 2026 16:33:18 +0000
Message-ID: <523671.patch.51cbf2738dbf@nixpkgs.nixlore.dev>
In-Reply-To: <523671@nixpkgs.nixlore.dev>
References: <523671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523671/commits/51cbf2738dbff481668d5caa229d74c19539b44c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 27da8a373793dc584b31038fb28c488abb9e152b)
---
 .../typesetting/tex/texlive/build-tex-env.nix | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index d6cd085286dd..7c5e870dfdcd 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -40,9 +40,6 @@ lib.fix (
     finalAttrs:
 
     let
-      withDocs = finalAttrs.withDocs or false;
-      withSources = finalAttrs.withSources or false;
-
       # if necessary, convert old style { pkgs = [ ... ]; } packages to attribute sets
       isOldPkgList = p: !p.outputSpecified or false && p ? pkgs && builtins.all (p: p ? tlType) p.pkgs;
       ensurePkgSets =
@@ -133,13 +130,13 @@ lib.fix (
                 lib.concatMap (
                   p:
                   lib.optional (p ? tex) p.tex
-                  ++ lib.optional ((withDocs || p ? man) && p ? texdoc) p.texdoc
-                  ++ lib.optional (withSources && p ? texsource) p.texsource
+                  ++ lib.optional ((finalAttrs.withDocs || p ? man) && p ? texdoc) p.texdoc
+                  ++ lib.optional (finalAttrs.withSources && p ? texsource) p.texsource
                 ) specified.wrong
               else
                 otherOutputs.tex or [ ]
-                ++ lib.optionals withDocs (otherOutputs.texdoc or [ ])
-                ++ lib.optionals withSources (otherOutputs.texsource or [ ])
+                ++ lib.optionals finalAttrs.withDocs (otherOutputs.texdoc or [ ])
+                ++ lib.optionals finalAttrs.withSources (otherOutputs.texsource or [ ])
             )
             ++ specifiedOutputs.tex or [ ]
             ++ specifiedOutputs.texdoc or [ ]
@@ -260,9 +257,9 @@ lib.fix (
       meta = {
         description =
           "TeX Live environment"
-          + lib.optionalString withDocs " with documentation"
-          + lib.optionalString (withDocs && withSources) " and"
-          + lib.optionalString withSources " with sources";
+          + lib.optionalString finalAttrs.withDocs " with documentation"
+          + lib.optionalString (finalAttrs.withDocs && finalAttrs.withSources) " and"
+          + lib.optionalString finalAttrs.withSources " with sources";
         platforms = lib.platforms.all;
         longDescription =
           "Contains the following packages and their transitive dependencies:\n - "
@@ -509,6 +506,10 @@ lib.fix (
 
         postactionScripts = builtins.catAttrs "postactionScript" pkgList.tlpkg;
 
+        # whethe to include doc, source containers
+        withDocs = false;
+        withSources = false;
+
         allowSubstitutes = true;
         preferLocalBuild = false;
 
