From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] fetchFromGitHub: take apiVersion, apiBaseUrl, and custom fetchFromGitProvider arguments
Date: Sun, 14 Jun 2026 16:08:51 +0000
Message-ID: <531707.patch.26aa6b1db629@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/26aa6b1db629d9afd8224f7103f20534d2ea7bb4
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 23 ++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 5f0b173a7456..f54522c9d394 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -6,6 +6,8 @@ lib.makeOverridable (
   lib.extendMkDerivation {
     constructDrv = fetchFromGitProvider;
     excludeDrvArgNames = [
+      "apiBaseUrl"
+      "apiVersion"
       "githubBase"
     ];
     extendDrvArgs =
@@ -15,6 +17,7 @@ lib.makeOverridable (
         revWithTag = finalAttrs.rev;
       in
       {
+        apiVersion ? 3,
         browsableUrl ? baseUrl,
         domain ? finalAttrs.githubBase,
         functionName ? "fetchFrom${finalAttrs.providerName}",
@@ -47,19 +50,23 @@ lib.makeOverridable (
             # Use the archive URI for non-private repos, as the API endpoint has
             # relatively restrictive rate limits for unauthenticated users.
             if finalAttrs.private then
-              let
-                endpoint = "/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${revWithTag}";
-              in
-              if finalAttrs.domain == "github.com" then
-                "https://api.github.com${endpoint}"
-              else
-                "https://${finalAttrs.domain}/api/v3${endpoint}"
+              "${finalAttrs.apiBaseUrl}/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${revWithTag}"
             else
               "${baseUrl}/archive/${revWithTag}.tar.gz"
           );
 
         derivationArgs = {
-          inherit githubBase;
+          inherit
+            apiVersion
+            githubBase
+            ;
+
+          apiBaseUrl = "https://${
+            if finalAttrs.domain == "github.com" then
+              "api.github.com"
+            else
+              finalAttrs.domain + "/api/v" + toString finalAttrs.apiVersion
+          }";
         };
         meta = meta // {
           identifiers = {
