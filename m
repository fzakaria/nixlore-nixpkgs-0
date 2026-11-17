From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] pkgs/fetchgithub: inline meta variable
Date: Tue, 17 Nov 2026 00:17:54 +0000
Message-ID: <589252.patch.23d9a32254b2@nixpkgs.nixlore.dev>
In-Reply-To: <589252@nixpkgs.nixlore.dev>
References: <589252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589252/commits/23d9a32254b2ebab199522f81db908a6a372c995
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 51 +++++++++++-----------
 1 file changed, 25 insertions(+), 26 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 5aa75c2aa24c..aaa9ebe11cd2 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -112,31 +112,6 @@ decorate (
         unsafeGetAttrPos "rev" args
     );
     baseUrl = "https://${githubBase}/${owner}/${repo}";
-    newMeta =
-      meta
-      // {
-        homepage = meta.homepage or baseUrl;
-        identifiers = {
-          purlParts =
-            if githubBase == "github.com" then
-              {
-                type = "github";
-                # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
-                spec = "${owner}/${repo}@${(revOrTag rev tag)}";
-              }
-            else
-              {
-                type = "generic";
-                # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
-                spec = "${repo}?vcs_url=https://${githubBase}/${owner}/${repo}@${(revOrTag rev tag)}";
-              };
-        }
-        // meta.identifiers or { };
-      }
-      // optionalAttrs (position != null) {
-        # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
-        position = "${position.file}:${toString position.line}";
-      };
     varBase = "NIX${optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
 
     gitRepoUrl = "${baseUrl}.git";
@@ -233,7 +208,31 @@ decorate (
       name =
         args.name
           or (repoRevToNameMaybe finalAttrs.repo (revOrTag finalAttrs.revCustom finalAttrs.tag) "github");
-      meta = newMeta;
+      meta =
+        meta
+        // {
+          homepage = meta.homepage or baseUrl;
+          identifiers = {
+            purlParts =
+              if githubBase == "github.com" then
+                {
+                  type = "github";
+                  # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
+                  spec = "${owner}/${repo}@${(revOrTag rev tag)}";
+                }
+              else
+                {
+                  type = "generic";
+                  # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
+                  spec = "${repo}?vcs_url=https://${githubBase}/${owner}/${repo}@${(revOrTag rev tag)}";
+                };
+          }
+          // meta.identifiers or { };
+        }
+        // optionalAttrs (position != null) {
+          # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
+          position = "${position.file}:${toString position.line}";
+        };
     }
   )
 )
