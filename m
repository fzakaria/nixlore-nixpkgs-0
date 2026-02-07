From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchFromGitHub: allows overriding function name
Date: Sat, 07 Feb 2026 04:46:43 +0000
Message-ID: <487838.patch.3a1906969dca@nixpkgs.nixlore.dev>
In-Reply-To: <487838@nixpkgs.nixlore.dev>
References: <487838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487838/commits/3a1906969dca027edcfdbeec361e8430f209f1b0
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow for better error message when used to fetch from other Git providers.
---
 pkgs/build-support/fetchgithub/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index f21256f5d57b..27a19b53b18d 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -48,6 +48,7 @@ decorate (
     repo,
     tag ? null,
     rev ? null,
+    functionName ? "fetchFromGitHub",
     # TODO(@ShamrockLee): Add back after reconstruction with lib.extendMkDerivation
     # name ? repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "github",
     private ? false,
@@ -60,7 +61,7 @@ decorate (
 
   assert (
     lib.xor (tag == null) (rev == null)
-    || throw "fetchFromGitHub requires one of either `rev` or `tag` to be provided (not both)."
+    || throw "${functionName} requires one of either `rev` or `tag` to be provided (not both)."
   );
 
   let
@@ -115,6 +116,7 @@ decorate (
         "repo"
         "tag"
         "rev"
+        "functionName"
         "private"
         "githubBase"
         "varPrefix"
@@ -135,7 +137,7 @@ decorate (
         in
         ''
           if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
-            echo "Error: Private fetchFromGitHub requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
+            echo "Error: Private ${functionName} requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
             exit 1
           fi
           cat > netrc <<EOF
