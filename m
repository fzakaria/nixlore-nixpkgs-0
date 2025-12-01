From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fetchFromGitLab: adopt fetchgit's postCheckout
Date: Mon, 01 Dec 2025 05:56:59 +0000
Message-ID: <466743.patch.bb3b66636c3b@nixpkgs.nixlore.dev>
In-Reply-To: <466743@nixpkgs.nixlore.dev>
References: <466743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466743/commits/bb3b66636c3b3c3cdf84b7964e15e059780640d3
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgitlab/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
index 5122e82b4939..5d26038d1087 100644
--- a/pkgs/build-support/fetchgitlab/default.nix
+++ b/pkgs/build-support/fetchgitlab/default.nix
@@ -17,6 +17,7 @@ lib.makeOverridable (
     domain ? "gitlab.com",
     group ? null,
     fetchSubmodules ? false,
+    postCheckout ? "",
     leaveDotGit ? false,
     deepClone ? false,
     forceFetchGit ? false,
@@ -26,10 +27,10 @@ lib.makeOverridable (
     ... # For hash agility
   }@args:
 
-  assert (
-    lib.xor (tag == null) (rev == null)
-    || throw "fetchFromGitLab requires one of either `rev` or `tag` to be provided (not both)."
-  );
+  assert
+    tag != null
+    || rev != null
+    || throw "fetchFromGitLab requires at least one of `rev` or `tag` to be provided.";
 
   let
     slug = lib.concatStringsSep "/" (
@@ -39,7 +40,7 @@ lib.makeOverridable (
         repo
       ]
     );
-    revWithTag = if tag != null then "refs/tags/" + tag else rev;
+    revWithTag = fetchgit.getRevWithTag { inherit rev tag; };
     escapedSlug = lib.replaceStrings [ "." "/" ] [ "%2E" "%2F" ] slug;
     escapedRevWithTag = lib.replaceStrings [ "+" "%" "/" ] [ "%2B" "%25" "%2F" ] revWithTag;
     passthruAttrs = removeAttrs args [
@@ -60,7 +61,7 @@ lib.makeOverridable (
 
     varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITLAB_PRIVATE_";
     useFetchGit =
-      fetchSubmodules || leaveDotGit || deepClone || forceFetchGit || (sparseCheckout != [ ]);
+      fetchSubmodules || postCheckout != "" || deepClone || forceFetchGit || (sparseCheckout != [ ]);
     fetcher = if useFetchGit then fetchgit else fetchzip;
 
     privateAttrs = lib.optionalAttrs private (
