From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] fetchgit: move leaveDotGit's rootDir assertion to meta.problems and extend to finalAttrs
Date: Mon, 07 Dec 2026 02:03:26 +0000
Message-ID: <598553.patch.e719d8bd5163@nixpkgs.nixlore.dev>
In-Reply-To: <598553@nixpkgs.nixlore.dev>
References: <598553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598553/commits/e719d8bd51639f5fb0877abec98c2d00909e80a7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the assertion to meta.problems for evaluation performance
and the broader coverage.

For coverage,
such assertion only covers the explicitly-specified
`leaveDotGit` argument before this change.
Extend such assertion to cover the implicit default.
Reference from the `finalAttrs` instead of the argument.
---
 pkgs/build-support/fetchgit/default.nix | 27 ++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index d3cfa441c50c..16e22b3e9e67 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -109,7 +109,7 @@ lib.makeOverridable (
           # It is typically for derived fetchers to pass down additional arguments,
           # and the specified arguments have lower precedence than other mkDerivation arguments.
           derivationArgs ? { },
-        }:
+        }@args:
 
         /*
           NOTE:
@@ -203,12 +203,7 @@ lib.makeOverridable (
             rootDir
             gitConfigFile
             ;
-          leaveDotGit =
-            if leaveDotGit != null then
-              assert rootDir != "" -> !leaveDotGit;
-              leaveDotGit
-            else
-              deepClone || fetchTags;
+          leaveDotGit = if leaveDotGit != null then leaveDotGit else deepClone || fetchTags;
           nonConeMode = lib.defaultTo (finalAttrs.rootDir != "") nonConeMode;
           inherit tag;
           revCustom = rev;
@@ -266,6 +261,24 @@ lib.makeOverridable (
               };
             }
             // meta.identifiers or { };
+            problems = meta.problems or { } // {
+              ${
+                if finalAttrs.leaveDotGit && finalAttrs.rootDir != "" then
+                  "fetchgit-internal-leaveDotGit-rootDir"
+                else
+                  null
+              } =
+                {
+                  kind = "broken";
+                  message =
+                    let
+                      happenToArgs = leaveDotGit && rootDir != "";
+                      pos = if happenToArgs then lib.unsafeGetAttrPos "leaveDotGit" args else null;
+                    in
+                    "fetchgit's `leaveDotGit` argument must be `false` when `rootDir` is not empty."
+                    + lib.optionalString (pos != null) " At ${pos.file}:${toString pos.line}";
+                };
+            };
           };
 
           env = derivationArgs.env or { } // {
