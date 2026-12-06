From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nix-prefetch-git: fix --rev tag fetching w/ --deepClone w/o --leave-dotGit
Date: Sun, 06 Dec 2026 17:47:43 +0000
Message-ID: <598390.patch.364570981001@nixpkgs.nixlore.dev>
In-Reply-To: <598390@nixpkgs.nixlore.dev>
References: <598390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598390/commits/3645709810011a534cd3a07aeb40e2c867592594
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchgit: fix { deepClone = true; leaveDotGit = false; }

Fix leftovers from commit 7e085677f996
("nix-prefetch-git: dont't fetch tags when deep clone unless leaving .git")
that hasn't been cleaned up by commit 09030960d56e
("nix-prefetch-git: restore the tag-related clone flags when leaving .git")

(cherry picked from commit a197605ceff4bfec7ba821bfb4a9ceeeb385c40a)
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 11 +++++++
 pkgs/build-support/fetchgit/tests.nix        | 34 ++++++++++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 112593d9d377..c3187c81ab3c 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -180,6 +180,12 @@ checkout_hash(){
         hash=$(hash_from_ref "$ref")
     fi
 
+    local refspec="$hash"
+    # If "$ref" is a tag, still fetch that ref so that `git cat-file` won't fail.
+    if [[ "$ref" = refs/tags/* ]]; then
+        refspec="+$ref:$ref"
+    fi
+
     local -a fetchTagsArgs=()
     # Avoid fetching all tags at clone time when not leaving .git,
     # but keep/restore the behaviour before
@@ -193,6 +199,11 @@ checkout_hash(){
     local -a fetchTargetArgs
     if [[ -n "$deepClone" ]]; then
         fetchTargetArgs=(origin)
+        # Avoid fetching unspecified branches and tags to enhance hash stability
+        # but only do so when not leaving .git for backward hash compatibility.
+        if [[ -z "$leaveDotGit" ]]; then
+            fetchTargetArgs+=("$refspec")
+        fi
     else
         fetchTargetArgs=(--depth=1 origin "$hash")
     fi
diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
index a4dbe6653b02..375a9fe5d61f 100644
--- a/pkgs/build-support/fetchgit/tests.nix
+++ b/pkgs/build-support/fetchgit/tests.nix
@@ -112,6 +112,40 @@
     hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
   };
 
+  simple-deep-tag-nogit = testers.invalidateFetcherByDrvHash fetchgit {
+    name = "simple-tag-nix-source";
+    url = "https://github.com/NixOS/nix";
+    tag = "2.3.15";
+    deepClone = true;
+    leaveDotGit = false;
+    hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
+  };
+
+  deep-describe-tag = testers.invalidateFetcherByDrvHash fetchgit {
+    name = "describe-tag-nix-source";
+    url = "https://github.com/NixOS/nix";
+    tag = "2.3.15";
+    deepClone = true;
+    leaveDotGit = false;
+    postCheckout = ''
+      { git -C "$out" describe || echo "git describe failed"; } | tee "$out"/describe-output.txt
+    '';
+    hash = "sha256-y7l+46lVP2pzJwGON5qEV0EoxWofRoWAym5q9VXvpc8=";
+  };
+
+  describe-tag-and-parent-rev = testers.invalidateFetcherByDrvHash fetchgit {
+    name = "describe-tag-and-parent-rev-nix-source";
+    url = "https://github.com/NixOS/nix";
+    tag = "2.3.15";
+    deepClone = true;
+    leaveDotGit = false;
+    postCheckout = ''
+      { git -C "$out" describe || echo "git describe failed"; } | tee "$out"/describe-output.txt
+      { git -C "$out" rev-parse HEAD~1 || echo "git rev-parse HEAD~1 failed"; } | tee "$out"/parent_commit.txt
+    '';
+    hash = "sha256-tPxc4mPweoS4PjBKj6PAGFsAAnQ52KXVSrnQl5cC7k0=";
+  };
+
   sparseCheckout = testers.invalidateFetcherByDrvHash fetchgit {
     name = "sparse-checkout-nix-source";
     url = "https://github.com/NixOS/nix";
