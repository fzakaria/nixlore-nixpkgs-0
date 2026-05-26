From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] build-support/fetchgitlab: remove throwIfNot usage
Date: Tue, 26 May 2026 18:28:52 +0000
Message-ID: <524535.patch.39e9827be7c4@nixpkgs.nixlore.dev>
In-Reply-To: <524535@nixpkgs.nixlore.dev>
References: <524535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524535/commits/39e9827be7c41a1669688ff5e7e1a708acc95574
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgitlab/default.nix | 75 +++++++++++-----------
 1 file changed, 39 insertions(+), 36 deletions(-)

diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
index c7f2d689885f..5122e82b4939 100644
--- a/pkgs/build-support/fetchgitlab/default.nix
+++ b/pkgs/build-support/fetchgitlab/default.nix
@@ -64,43 +64,46 @@ lib.makeOverridable (
     fetcher = if useFetchGit then fetchgit else fetchzip;
 
     privateAttrs = lib.optionalAttrs private (
-      lib.throwIfNot (protocol == "https") "private token login is only supported for https" {
-        netrcPhase = ''
-          if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
-            echo "Error: Private fetchFromGitLab requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
-            exit 1
-          fi
-        ''
-        + (
-          if useFetchGit then
-            # GitLab supports HTTP Basic Authentication only when Git is used:
-            # https://docs.gitlab.com/ee/user/project/settings/project_access_tokens.html#project-access-tokens
-            ''
-              cat > netrc <<EOF
-              machine ${domain}
-                      login ''$${varBase}USERNAME
-                      password ''$${varBase}PASSWORD
-              EOF
-            ''
-          else
-            # Access via the GitLab API requires a custom header and does not work
-            # with HTTP Basic Authentication:
-            # https://docs.gitlab.com/ee/api/#personalprojectgroup-access-tokens
-            ''
-              # needed because fetchurl always sets --netrc-file if a netrcPhase is present
-              touch netrc
+      if protocol != "https" then
+        throw "private token login is only supported for https"
+      else
+        {
+          netrcPhase = ''
+            if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
+              echo "Error: Private fetchFromGitLab requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
+              exit 1
+            fi
+          ''
+          + (
+            if useFetchGit then
+              # GitLab supports HTTP Basic Authentication only when Git is used:
+              # https://docs.gitlab.com/ee/user/project/settings/project_access_tokens.html#project-access-tokens
+              ''
+                cat > netrc <<EOF
+                machine ${domain}
+                        login ''$${varBase}USERNAME
+                        password ''$${varBase}PASSWORD
+                EOF
+              ''
+            else
+              # Access via the GitLab API requires a custom header and does not work
+              # with HTTP Basic Authentication:
+              # https://docs.gitlab.com/ee/api/#personalprojectgroup-access-tokens
+              ''
+                # needed because fetchurl always sets --netrc-file if a netrcPhase is present
+                touch netrc
 
-              cat > private-token <<EOF
-              PRIVATE-TOKEN: ''$${varBase}PASSWORD
-              EOF
-              curlOpts="$curlOpts --header @./private-token"
-            ''
-        );
-        netrcImpureEnvVars = [
-          "${varBase}USERNAME"
-          "${varBase}PASSWORD"
-        ];
-      }
+                cat > private-token <<EOF
+                PRIVATE-TOKEN: ''$${varBase}PASSWORD
+                EOF
+                curlOpts="$curlOpts --header @./private-token"
+              ''
+          );
+          netrcImpureEnvVars = [
+            "${varBase}USERNAME"
+            "${varBase}PASSWORD"
+          ];
+        }
     );
 
     gitRepoUrl = "${protocol}://${domain}/${slug}.git";
