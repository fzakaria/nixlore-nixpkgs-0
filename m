From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] fetchgit: warn for implicit leaveDotGit == true and encourage postCheckout
Date: Mon, 07 Dec 2026 02:03:28 +0000
Message-ID: <598553.patch.ce1b3c8c18f0@nixpkgs.nixlore.dev>
In-Reply-To: <598553@nixpkgs.nixlore.dev>
References: <598553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598553/commits/ce1b3c8c18f05fdc5da283fb9efb5228a231e4a7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix  | 7 ++++++-
 pkgs/build-support/fetchgit/tests.nix    | 6 ++++--
 pkgs/build-support/fetchgithub/tests.nix | 3 +--
 3 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index cb5243496138..a64608947cee 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -219,7 +219,12 @@ lib.makeOverridable (
                   * `leaveDotGit = true` for the legacy behaviour.
                 '' true
               else
-                true
+                lib.warn ''
+                  ${name} ${url}@${(lib.revOrTag rev tag)}:
+                  `leaveDotGit` is implicitly switched on when switching on `deepClone` or `fetchTags` without a non-empty `postCheckout`, which makes the result FOD less reproducible.
+                  * Set `leaveDotGit = false` and place extra Git commands inside `postCheckout` to enhance reproducibility, or
+                  * Set `leaveDotGit = true` explicitly to silence this warning.
+                '' true
             else
               false;
           nonConeMode = lib.defaultTo (finalAttrs.rootDir != "") nonConeMode;
diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
index 375a9fe5d61f..8245152edced 100644
--- a/pkgs/build-support/fetchgit/tests.nix
+++ b/pkgs/build-support/fetchgit/tests.nix
@@ -62,6 +62,7 @@
     url = "https://github.com/NixOS/nix";
     rev = "9d9dbe6ed05854e03811c361a3380e09183f4f4a";
     deepClone = true;
+    leaveDotGit = true;
     hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
     postFetch = ''
       rm -r $out/.git
@@ -82,6 +83,7 @@
     url = "https://github.com/NixOS/nix";
     rev = "9d9dbe6ed05854e03811c361a3380e09183f4f4a";
     deepClone = true;
+    leaveDotGit = true;
     postFetch = ''
       { git -C "$out" rev-parse HEAD~1 || echo "git rev-parse HEAD~1 failed"; } | tee "$out"/parent_commit.txt
       rm -r $out/.git
@@ -106,6 +108,7 @@
     url = "https://github.com/NixOS/nix";
     tag = "2.3.15";
     deepClone = true;
+    leaveDotGit = true;
     postFetch = ''
       rm -r "$out"/.git
     '';
@@ -200,9 +203,8 @@
     rev = "26473335b84ead88ee0a3b649b1c7fa4a91cfd4a";
     sha256 = "sha256-3zWogs6EZBnzUfz6gBnigETTKGYl9KFKFgsy6Bl4DME=";
     deepClone = true;
+    leaveDotGit = true;
     fetchSubmodules = true;
-    # deepClone implies leaveDotGit, so delete the .git directory after
-    # fetching to distinguish from the submodule-leave-git-deep test.
     postFetch = "rm -r $out/.git";
   };
 
diff --git a/pkgs/build-support/fetchgithub/tests.nix b/pkgs/build-support/fetchgithub/tests.nix
index 443bd052fcb6..0efafd13f4da 100644
--- a/pkgs/build-support/fetchgithub/tests.nix
+++ b/pkgs/build-support/fetchgithub/tests.nix
@@ -87,9 +87,8 @@
     rev = "26473335b84ead88ee0a3b649b1c7fa4a91cfd4a";
     sha256 = "sha256-3zWogs6EZBnzUfz6gBnigETTKGYl9KFKFgsy6Bl4DME=";
     deepClone = true;
+    leaveDotGit = true;
     fetchSubmodules = true;
-    # deepClone implies leaveDotGit, so delete the .git directory after
-    # fetching to distinguish from the submodule-leave-git-deep test.
     postFetch = "rm -r $out/.git";
   };
 
