From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/22] fetchFromGitProvider: move GitHub-specific meta.identifiers.purlParts to fetchFromGitHub
Date: Sun, 14 Jun 2026 16:08:46 +0000
Message-ID: <531707.patch.4dce4ffff8d3@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/4dce4ffff8d31bfc990f53b4463fa6cb6f31e46b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix    | 19 +++++++++++++++++++
 .../fetchgitprovider/default.nix              | 18 +++++-------------
 2 files changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index c601cbe3edce..5f0b173a7456 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -20,6 +20,7 @@ lib.makeOverridable (
         functionName ? "fetchFrom${finalAttrs.providerName}",
         githubBase ? "github.com",
         providerName ? "GitHub",
+        meta ? { },
         ...
       }@args:
       {
@@ -60,6 +61,24 @@ lib.makeOverridable (
         derivationArgs = {
           inherit githubBase;
         };
+        meta = meta // {
+          identifiers = {
+            purlParts =
+              if finalAttrs.domain == "github.com" then
+                {
+                  type = "github";
+                  # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
+                  spec = "${finalAttrs.owner}/${finalAttrs.repo}@${(lib.revOrTag finalAttrs.revCustom finalAttrs.tag)}";
+                }
+              else
+                {
+                  type = "generic";
+                  # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
+                  spec = "${finalAttrs.repo}?vcs_url=${finalAttrs.gitRepoUrl}@${(lib.revOrTag finalAttrs.revCustom finalAttrs.tag)}";
+                };
+          }
+          // meta.identifiers or { };
+        };
       };
   }
 )
diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
index f519370e93ce..494a68f7c8de 100644
--- a/pkgs/build-support/fetchgitprovider/default.nix
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -148,19 +148,11 @@ lib.extendMkDerivation rec {
       // {
         ${if finalAttrs.browsableUrl != null then "homepage" else null} = meta.homepage or finalAttrs.browsableUrl;
         identifiers = {
-          purlParts =
-            if domain == "github.com" then
-              {
-                type = "github";
-                # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
-                spec = "${owner}/${repo}@${(lib.revOrTag rev tag)}";
-              }
-            else
-              {
-                type = "generic";
-                # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
-                spec = "${repo}?vcs_url=${gitRepoUrl}@${(lib.revOrTag rev tag)}";
-              };
+          purlParts = {
+            type = "generic";
+            # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
+            spec = "${finalAttrs.repo}?vcs_url=${finalAttrs.gitRepoUrl}@${(lib.revOrTag finalAttrs.revCustom finalAttrs.tag)}";
+          };
         }
         // meta.identifiers or { };
       }
