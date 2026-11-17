From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fetchFromGitHub: derive purl from finalAttrs
Date: Tue, 17 Nov 2026 13:10:49 +0000
Message-ID: <589507.patch.5a5e4efdc117@nixpkgs.nixlore.dev>
In-Reply-To: <589507@nixpkgs.nixlore.dev>
References: <589507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589507/commits/5a5e4efdc1174f86877bcb51bc9e5a6dbada4067
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 9fe50cf885bc..60ae818c84a7 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -213,17 +213,22 @@ decorate (
         homepage = meta.homepage or baseUrl;
         identifiers = {
           purlParts =
-            if githubBase == "github.com" then
+            let
+              # Follow `overrideAttrs` like the URLs do. Prefer the tag, since
+              # finalAttrs.rev is `refs/tags/<tag>` on the fetchzip path.
+              version = revOrTag finalAttrs.rev finalAttrs.tag;
+            in
+            if finalAttrs.githubBase == "github.com" then
               {
                 type = "github";
                 # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
-                spec = "${owner}/${repo}@${(revOrTag rev tag)}";
+                spec = "${finalAttrs.owner}/${finalAttrs.repo}@${version}";
               }
             else
               {
                 type = "generic";
                 # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
-                spec = "${repo}?vcs_url=https://${githubBase}/${owner}/${repo}@${(revOrTag rev tag)}";
+                spec = "${finalAttrs.repo}?vcs_url=${baseUrl}@${version}";
               };
         }
         // meta.identifiers or { };
