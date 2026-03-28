From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] importNpmLock: add support for npm mirror
Date: Sat, 28 Mar 2026 11:38:32 +0000
Message-ID: <504349.patch.cc3ee953bab4@nixpkgs.nixlore.dev>
In-Reply-To: <504349@nixpkgs.nixlore.dev>
References: <504349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504349/commits/cc3ee953bab4b356624c00db4b4db153d56fcc7b
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../node/import-npm-lock/default.nix             | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index e52f10a9cd40..2e77f195a442 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -32,9 +32,12 @@ let
       if module ? "resolved" && module.resolved != null then
         (
           let
-            # Parse scheme from URL
-            mUrl = match "(.+)://(.+)" module.resolved;
+            # Parse scheme from URL.
+            mUrl = match "(.+)://(.+)/(.+)" module.resolved;
             scheme = elemAt mUrl 0;
+            host = elemAt mUrl 1;
+            path = elemAt mUrl 2;
+            url = if host == "registry.npmjs.org" then "mirror://npm/${path}" else module.resolved;
           in
           (
             if mUrl == null then
@@ -47,20 +50,19 @@ let
             else if (scheme == "http" || scheme == "https") then
               (fetchurl (
                 {
-                  url = module.resolved;
+                  inherit url;
                   hash = module.integrity;
                 }
                 // fetcherOpts
               ))
             else if lib.hasPrefix "git" module.resolved then
               let
-                url = elemAt mUrl 1;
-                urlParts = lib.splitString "#" url;
-                commit = if builtins.length urlParts == 2 then elemAt urlParts 1 else null;
+                pathParts = lib.splitString "#" path;
+                commit = if builtins.length pathParts == 2 then elemAt pathParts 1 else null;
               in
               (fetchGit (
                 {
-                  url = "${scheme}://${elemAt urlParts 0}";
+                  url = "${scheme}://${host}/${elemAt pathParts 0}";
                 }
                 // lib.optionalAttrs (commit != null) {
                   rev = commit;
