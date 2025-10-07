From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] fetchFromBitbucket: implement fetchgit codepath
Date: Tue, 07 Oct 2025 17:44:01 +0000
Message-ID: <449581.patch.e0e21693fa70@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/e0e21693fa70fc7acf4a349407127cb93e037cce
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows `fetchFromBitbucket` to interface with `fetchgit` if
git-related arguments are given.
---
 pkgs/build-support/fetchbitbucket/default.nix | 105 ++++++++++++++++--
 1 file changed, 93 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/fetchbitbucket/default.nix b/pkgs/build-support/fetchbitbucket/default.nix
index b5f04d8afbd1..31dc8b6bec83 100644
--- a/pkgs/build-support/fetchbitbucket/default.nix
+++ b/pkgs/build-support/fetchbitbucket/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   repoRevToNameMaybe,
+  fetchgit,
   fetchzip,
 }:
 
@@ -8,23 +9,103 @@ lib.makeOverridable (
   {
     owner,
     repo,
-    rev,
-    name ? repoRevToNameMaybe repo rev "bitbucket",
+    tag ? null,
+    rev ? null,
+    name ? repoRevToNameMaybe repo (lib.revOrTag rev tag) "bitbucket",
+    fetchSubmodules ? false,
+    leaveDotGit ? false,
+    deepClone ? false,
+    forceFetchGit ? false,
+    fetchLFS ? false,
+    rootDir ? "",
+    sparseCheckout ? lib.optional (rootDir != "") rootDir,
+    meta ? { },
     ... # For hash agility
   }@args:
-  fetchzip (
-    {
-      inherit name;
-      url = "https://bitbucket.org/${owner}/${repo}/get/${lib.strings.escapeURL rev}.tar.gz";
-      meta.homepage = "https://bitbucket.org/${owner}/${repo}/";
-    }
-    // removeAttrs args [
+
+  assert (
+    lib.assertMsg (lib.xor (tag == null) (
+      rev == null
+    )) "fetchFromBitbucket requires one of either `rev` or `tag` to be provided (not both)."
+  );
+
+  let
+    position = (
+      if args.meta.description or null != null then
+        builtins.unsafeGetAttrPos "description" args.meta
+      else if tag != null then
+        builtins.unsafeGetAttrPos "tag" args
+      else
+        builtins.unsafeGetAttrPos "rev" args
+    );
+    baseUrl = "https://bitbucket.org/${owner}/${repo}";
+    newMeta =
+      meta
+      // {
+        homepage = meta.homepage or baseUrl;
+      }
+      // lib.optionalAttrs (position != null) {
+        # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
+        position = "${position.file}:${toString position.line}";
+      };
+    gitRepoUrl = "${baseUrl}.git";
+
+    # the tag is escaped to support mercurial-based tags as bitbucket supports them
+    revWithTag = if tag != null then "refs/tags/${lib.strings.escapeURL tag}" else rev;
+
+    passthruAttrs = removeAttrs args [
       "owner"
       "repo"
       "rev"
-    ]
-  )
+      "tag"
+      "fetchSubmodules"
+      "forceFetchGit"
+    ];
+
+    useFetchGit =
+      fetchSubmodules
+      || (leaveDotGit == true)
+      || deepClone
+      || forceFetchGit
+      || fetchLFS
+      || (rootDir != "")
+      || (sparseCheckout != [ ]);
+
+    fetcher = if useFetchGit then fetchgit else fetchzip;
+
+    fetcherArgs =
+      (
+        if useFetchGit then
+          {
+            inherit
+              rev
+              tag
+              deepClone
+              fetchSubmodules
+              sparseCheckout
+              fetchLFS
+              ;
+            url = gitRepoUrl;
+          }
+          // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
+        else
+          {
+            url = "https://bitbucket.org/${owner}/${repo}/get/${revWithTag}.tar.gz";
+            extension = "tar.gz";
+            passthru = {
+              inherit gitRepoUrl;
+            };
+          }
+      )
+      // passthruAttrs
+      // {
+        inherit name;
+      };
+  in
+  fetcher fetcherArgs
   // {
-    inherit rev;
+    meta = newMeta;
+    inherit owner repo tag;
+    rev = revWithTag;
   }
 )
