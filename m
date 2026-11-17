From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fetchFromGitHub: derive URLs from finalAttrs
Date: Tue, 17 Nov 2026 13:10:48 +0000
Message-ID: <589507.patch.bc0d1553878b@nixpkgs.nixlore.dev>
In-Reply-To: <589507@nixpkgs.nixlore.dev>
References: <589507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589507/commits/bc0d1553878b81be5e71d9e74612b78ed5c195eb
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 15 ++++++++----
 pkgs/build-support/fetchgithub/tests.nix   | 28 ++++++++++++++++++++++
 2 files changed, 39 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index b7ebdc901c6c..9fe50cf885bc 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -109,13 +109,16 @@ decorate (
       else
         unsafeGetAttrPos "rev" args
     );
-    baseUrl = "https://${githubBase}/${owner}/${repo}";
     varBase = "NIX${optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
   in
   # We prefer fetchzip in cases we don't need submodules as the hash
   # is more stable in that case.
   (if useFetchZip then fetchzip else fetchgit) (
     finalAttrs:
+    let
+      # Follow `overrideAttrs` on `githubBase`, `owner` and `repo`.
+      baseUrl = "https://${finalAttrs.githubBase}/${finalAttrs.owner}/${finalAttrs.repo}";
+    in
     removeAttrs args (
       if useFetchZip then removedPassthruFetchZipNames else removedPassthruFetchGitNames
     )
@@ -132,10 +135,10 @@ decorate (
               let
                 endpoint = "/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${finalAttrs.rev}";
               in
-              if githubBase == "github.com" then
+              if finalAttrs.githubBase == "github.com" then
                 "https://api.github.com${endpoint}"
               else
-                "https://${githubBase}/api/v3${endpoint}"
+                "https://${finalAttrs.githubBase}/api/v3${endpoint}"
             else
               "${baseUrl}/archive/${finalAttrs.rev}.tar.gz";
           extension = "tar.gz";
@@ -179,7 +182,11 @@ decorate (
         # - Fetching with git works using https://github.com but not with the GitHub API endpoint
         # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
         let
-          machineName = if githubBase == "github.com" && useFetchZip then "api.github.com" else githubBase;
+          machineName =
+            if finalAttrs.githubBase == "github.com" && useFetchZip then
+              "api.github.com"
+            else
+              finalAttrs.githubBase;
         in
         ''
           if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
diff --git a/pkgs/build-support/fetchgithub/tests.nix b/pkgs/build-support/fetchgithub/tests.nix
index 1231eae5479c..443bd052fcb6 100644
--- a/pkgs/build-support/fetchgithub/tests.nix
+++ b/pkgs/build-support/fetchgithub/tests.nix
@@ -160,4 +160,32 @@
         rev = "0000000000000000000000000000000000000000";
         hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
       };
+
+  # `overrideAttrs` on `owner` must reach the fetchzip URL.
+  # The original owner doesn't exist, so this **only** builds if the override is respected.
+  overrideAttrs-owner =
+    testers.invalidateFetcherByDrvHash (args: (fetchFromGitHub args).overrideAttrs { owner = "NixOS"; })
+      {
+        name = "fetchFromGitHub-overrideAttrs-owner";
+        owner = "this-owner-does-not-exist";
+        repo = "nix";
+        rev = "9d9dbe6ed05854e03811c361a3380e09183f4f4a";
+        hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
+      };
+
+  # `overrideAttrs` on `owner` must reach the fetchgit URL.
+  # The original owner doesn't exist, so this **only** builds if the override is respected.
+  overrideAttrs-owner-fetchgit =
+    testers.invalidateFetcherByDrvHash (args: (fetchFromGitHub args).overrideAttrs { owner = "NixOS"; })
+      {
+        name = "fetchFromGitHub-overrideAttrs-owner-fetchgit";
+        owner = "this-owner-does-not-exist";
+        repo = "nix";
+        rev = "9d9dbe6ed05854e03811c361a3380e09183f4f4a";
+        sparseCheckout = [
+          "src"
+          "tests"
+        ];
+        hash = "sha256-g1PHGTWgAcd/+sXHo1o6AjVWCvC6HiocOfMbMh873LQ=";
+      };
 }
