From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.fetch{git,FromGitHub}: correct .git cleanup
Date: Tue, 01 Dec 2026 10:35:43 +0000
Message-ID: <596048.patch.b014149914bc@nixpkgs.nixlore.dev>
In-Reply-To: <596048@nixpkgs.nixlore.dev>
References: <596048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596048/commits/b014149914bca11f81a47fcba9671464f7aaa7a0
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `leaveDotGit` with `fetchgit`, or any of the options that
imply it -- notably including `fetchSubmodules` -- it's strongly
recommended to delete the `.git` directory entries before the FOD hash
is computed.  When there are submodules, there will be more than one
`.git` file or directory, so it's necessary to delete them all.

Fix the `postFetch` cleanup steps in the relevant fetchgit and
fetchFromGitHub tests to clean up all the `.git` directory entries, not
only the one at the root of the checkout.
---
 pkgs/build-support/fetchgit/tests.nix    | 11 +++++++----
 pkgs/build-support/fetchgithub/tests.nix | 11 +++++++----
 2 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
index 25bb55ed53bf..f8ce0421384c 100644
--- a/pkgs/build-support/fetchgit/tests.nix
+++ b/pkgs/build-support/fetchgit/tests.nix
@@ -97,12 +97,15 @@
     name = "submodule-deep-source";
     url = "https://github.com/pineapplehunter/nix-test-repo-with-submodule";
     rev = "26473335b84ead88ee0a3b649b1c7fa4a91cfd4a";
-    sha256 = "sha256-3zWogs6EZBnzUfz6gBnigETTKGYl9KFKFgsy6Bl4DME=";
+    sha256 = "sha256-rmP8PQT0wJBopdtr/hsB7Y/L1G+ZPdHC2r9LB05Qrj4=";
     deepClone = true;
     fetchSubmodules = true;
-    # deepClone implies leaveDotGit, so delete the .git directory after
-    # fetching to distinguish from the submodule-leave-git-deep test.
-    postFetch = "rm -r $out/.git";
+    # deepClone implies leaveDotGit, so delete the .git directory and submodule
+    # .git files after fetching to distinguish from the
+    # submodule-leave-git-deep test.
+    postFetch = ''
+      find "$out" -name .git -exec rm -rf -- {} +
+    '';
   };
 
   submodule-revision-count = testers.invalidateFetcherByDrvHash fetchgit {
diff --git a/pkgs/build-support/fetchgithub/tests.nix b/pkgs/build-support/fetchgithub/tests.nix
index 443bd052fcb6..07ae368b8c84 100644
--- a/pkgs/build-support/fetchgithub/tests.nix
+++ b/pkgs/build-support/fetchgithub/tests.nix
@@ -85,12 +85,15 @@
     owner = "pineapplehunter";
     repo = "nix-test-repo-with-submodule";
     rev = "26473335b84ead88ee0a3b649b1c7fa4a91cfd4a";
-    sha256 = "sha256-3zWogs6EZBnzUfz6gBnigETTKGYl9KFKFgsy6Bl4DME=";
+    sha256 = "sha256-rmP8PQT0wJBopdtr/hsB7Y/L1G+ZPdHC2r9LB05Qrj4=";
     deepClone = true;
     fetchSubmodules = true;
-    # deepClone implies leaveDotGit, so delete the .git directory after
-    # fetching to distinguish from the submodule-leave-git-deep test.
-    postFetch = "rm -r $out/.git";
+    # deepClone implies leaveDotGit, so delete the .git directory and submodule
+    # .git files after fetching to distinguish from the
+    # submodule-leave-git-deep test.
+    postFetch = ''
+      find "$out" -name .git -exec rm -rf -- {} +
+    '';
   };
 
   submodule-leave-git-deep = testers.invalidateFetcherByDrvHash fetchFromGitHub {
