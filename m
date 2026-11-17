From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] pkgs/fetchgithub: inline fetcher variables
Date: Tue, 17 Nov 2026 00:17:52 +0000
Message-ID: <589252.patch.347445af3374@nixpkgs.nixlore.dev>
In-Reply-To: <589252@nixpkgs.nixlore.dev>
References: <589252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589252/commits/347445af33740d15ee169764e9d95db975e6f8f5
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 142 ++++++++++-----------
 1 file changed, 70 insertions(+), 72 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 4322b3d2830a..2c0fd785b386 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -138,9 +138,6 @@ decorate (
         position = "${position.file}:${toString position.line}";
       };
     varBase = "NIX${optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
-    # We prefer fetchzip in cases we don't need submodules as the hash
-    # is more stable in that case.
-    fetcher = if useFetchGit then fetchgit else fetchzip;
     privateAttrs = optionalAttrs private {
       netrcPhase =
         # When using private repos:
@@ -168,76 +165,77 @@ decorate (
 
     gitRepoUrl = "${baseUrl}.git";
 
-    fetcherArgs =
-      finalAttrs:
-      removeAttrs args (
-        if useFetchGit then removedPassthruFetchGitNames else removedPassthruFetchZipNames
-      )
-      // (
-        if useFetchGit then
-          useFetchGitArgsWDPassing
-          // {
-            inherit tag rev;
-            url = gitRepoUrl;
-            inherit passthru;
-            derivationArgs = {
-              inherit
-                githubBase
-                owner
-                repo
-                ;
-            };
-          }
-        else
-          let
-            revWithTag = finalAttrs.rev;
-          in
-          {
-            # Use the API endpoint for private repos, as the archive URI doesn't
-            # support access with GitHub's fine-grained access tokens.
-            #
-            # Use the archive URI for non-private repos, as the API endpoint has
-            # relatively restrictive rate limits for unauthenticated users.
-            url =
-              if private then
-                let
-                  endpoint = "/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${revWithTag}";
-                in
-                if githubBase == "github.com" then
-                  "https://api.github.com${endpoint}"
-                else
-                  "https://${githubBase}/api/v3${endpoint}"
+  in
+  # We prefer fetchzip in cases we don't need submodules as the hash
+  # is more stable in that case.
+  (if useFetchGit then fetchgit else fetchzip) (
+    finalAttrs:
+    removeAttrs args (
+      if useFetchGit then removedPassthruFetchGitNames else removedPassthruFetchZipNames
+    )
+    // (
+      if useFetchGit then
+        useFetchGitArgsWDPassing
+        // {
+          inherit tag rev;
+          url = gitRepoUrl;
+          inherit passthru;
+          derivationArgs = {
+            inherit
+              githubBase
+              owner
+              repo
+              ;
+          };
+        }
+      else
+        let
+          revWithTag = finalAttrs.rev;
+        in
+        {
+          # Use the API endpoint for private repos, as the archive URI doesn't
+          # support access with GitHub's fine-grained access tokens.
+          #
+          # Use the archive URI for non-private repos, as the API endpoint has
+          # relatively restrictive rate limits for unauthenticated users.
+          url =
+            if private then
+              let
+                endpoint = "/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${revWithTag}";
+              in
+              if githubBase == "github.com" then
+                "https://api.github.com${endpoint}"
               else
-                "${baseUrl}/archive/${revWithTag}.tar.gz";
-            extension = "tar.gz";
-            derivationArgs = {
-              inherit
-                githubBase
-                owner
-                repo
-                tag
-                ;
-              rev = fetchgit.getRevWithTag {
-                inherit (finalAttrs) tag;
-                rev = finalAttrs.revCustom;
-              };
-              revCustom = rev;
+                "https://${githubBase}/api/v3${endpoint}"
+            else
+              "${baseUrl}/archive/${revWithTag}.tar.gz";
+          extension = "tar.gz";
+          derivationArgs = {
+            inherit
+              githubBase
+              owner
+              repo
+              tag
+              ;
+            rev = fetchgit.getRevWithTag {
+              inherit (finalAttrs) tag;
+              rev = finalAttrs.revCustom;
             };
-            passthru = {
-              inherit gitRepoUrl;
-            }
-            // passthru;
+            revCustom = rev;
+          };
+          passthru = {
+            inherit gitRepoUrl;
           }
-      )
-      // privateAttrs
-      // {
-        # TODO(@ShamrockLee): Change back to `inherit name;` after reconstruction with lib.extendMkDerivation
-        name =
-          args.name
-            or (repoRevToNameMaybe finalAttrs.repo (revOrTag finalAttrs.revCustom finalAttrs.tag) "github");
-        meta = newMeta;
-      };
-  in
-
-  fetcher fetcherArgs
+          // passthru;
+        }
+    )
+    // privateAttrs
+    // {
+      # TODO(@ShamrockLee): Change back to `inherit name;` after reconstruction with lib.extendMkDerivation
+      name =
+        args.name
+          or (repoRevToNameMaybe finalAttrs.repo (revOrTag finalAttrs.revCustom finalAttrs.tag) "github");
+      meta = newMeta;
+    }
+  )
 )
