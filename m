From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] pkgs/fetchgithub: avoid position merge
Date: Mon, 16 Nov 2026 14:53:02 +0000
Message-ID: <589054.patch.97944256b761@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/97944256b761a43e46868db8080d5f4bc677f5d6
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 44 ++++++++++------------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index bfadc9253410..3e6aca8f2af5 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -205,31 +205,27 @@ decorate (
       name =
         args.name
           or (repoRevToNameMaybe finalAttrs.repo (revOrTag finalAttrs.revCustom finalAttrs.tag) "github");
-      meta =
-        meta
-        // {
-          homepage = meta.homepage or baseUrl;
-          identifiers = {
-            purlParts =
-              if githubBase == "github.com" then
-                {
-                  type = "github";
-                  # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
-                  spec = "${owner}/${repo}@${(revOrTag rev tag)}";
-                }
-              else
-                {
-                  type = "generic";
-                  # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
-                  spec = "${repo}?vcs_url=https://${githubBase}/${owner}/${repo}@${(revOrTag rev tag)}";
-                };
-          }
-          // meta.identifiers or { };
+      meta = meta // {
+        homepage = meta.homepage or baseUrl;
+        identifiers = {
+          purlParts =
+            if githubBase == "github.com" then
+              {
+                type = "github";
+                # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
+                spec = "${owner}/${repo}@${(revOrTag rev tag)}";
+              }
+            else
+              {
+                type = "generic";
+                # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
+                spec = "${repo}?vcs_url=https://${githubBase}/${owner}/${repo}@${(revOrTag rev tag)}";
+              };
         }
-        // optionalAttrs (position != null) {
-          # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
-          position = "${position.file}:${toString position.line}";
-        };
+        // meta.identifiers or { };
+        # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
+        ${if position != null then "position" else null} = "${position.file}:${toString position.line}";
+      };
     }
   )
 )
