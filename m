From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] fetchgit: move assertions down to argument values
Date: Sat, 15 Nov 2025 20:10:09 +0000
Message-ID: <462032.patch.1d6c7d66505d@nixpkgs.nixlore.dev>
In-Reply-To: <462032@nixpkgs.nixlore.dev>
References: <462032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462032/commits/1d6c7d66505debebd6bdc5877d45f8833c4616b5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 5a8ea3cf0488..4d0c2c7af8b1 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -128,10 +128,6 @@ lib.makeOverridable (
           server admins start using the new version?
         */
 
-        assert nonConeMode -> (sparseCheckout != [ ]);
-        assert fetchTags -> leaveDotGit;
-        assert rootDir != "" -> !leaveDotGit;
-
         if builtins.isString sparseCheckout then
           # Changed to throw on 2023-06-04
           throw
@@ -154,14 +150,15 @@ lib.makeOverridable (
             inherit outputHash outputHashAlgo;
             outputHashMode = "recursive";
 
-            # git-sparse-checkout(1) says:
-            # > When the --stdin option is provided, the directories or patterns are read
-            # > from standard in as a newline-delimited list instead of from the arguments.
-            sparseCheckout = builtins.concatStringsSep "\n" sparseCheckout;
+            sparseCheckout =
+              assert nonConeMode -> (sparseCheckout != [ ]);
+              # git-sparse-checkout(1) says:
+              # > When the --stdin option is provided, the directories or patterns are read
+              # > from standard in as a newline-delimited list instead of from the arguments.
+              builtins.concatStringsSep "\n" sparseCheckout;
 
             inherit
               url
-              leaveDotGit
               fetchLFS
               fetchSubmodules
               deepClone
@@ -173,6 +170,10 @@ lib.makeOverridable (
               rootDir
               gitConfigFile
               ;
+            leaveDotGit =
+              assert fetchTags -> leaveDotGit;
+              assert rootDir != "" -> !leaveDotGit;
+              leaveDotGit;
             inherit tag;
             revCustom = rev;
             rev = getRevWithTag {
