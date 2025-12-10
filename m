From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] nix-prefetch-git: take --fetch-submodule-tags to fetch all tags for a submodule
Date: Wed, 10 Dec 2025 18:54:00 +0000
Message-ID: <469678.patch.655eb6fe0b2b@nixpkgs.nixlore.dev>
In-Reply-To: <469678@nixpkgs.nixlore.dev>
References: <469678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469678/commits/655eb6fe0b2be9afd0fa5ab74229204cb46f26f4
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/nix-prefetch-git | 24 ++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 92b9b6230acd..a5b942ab9be3 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -12,6 +12,7 @@ fetchSubmodules=
 fetchLFS=
 builder=
 fetchTags=
+declare -A fetchSubmoduleTags=()
 declare -A tagsToFetch=()
 branchName=$NIX_PREFETCH_GIT_BRANCH_NAME
 
@@ -60,8 +61,11 @@ Options:
       --fetch-submodules Fetch submodules.
       --fetch-submodule-tag subpath tag
           Fetch a tag for a submodule or the main repo, useful for reproducible \`git describe'.
+      --fetch-submodule-tags subpath
+          Fetch all tags for a submodule, useful for update scripts.
+          This is less reproducible than \`--fetch-submodule-tag' and is not recommended for typical fetcher calls.
       --fetch-tag     Fetch the specified tag for the main repo, equivalent to \`--fetch-submodule-tag "" tag'.
-      --fetch-tags    Fetch all tags. This option is less reproducible than \`--fetch-submodule-tag'.
+      --fetch-tags    Fetch all tags for the main repo, equivalent to \`--fetch-submodule-tags ""'.
       --builder       Clone as fetchgit does, but url, rev, and out option are mandatory.
       --no-add-path   Do not actually add the contents of the git repo to the store.
       --root-dir dir  Directory in the repository that will be copied to the output instead of the full repository.
@@ -96,8 +100,9 @@ for arg; do
             --fetch-lfs) fetchLFS=true;;
             --fetch-submodules) fetchSubmodules=true;;
             --fetch-submodule-tag) argfun=add_submodule_tag_key;;
+            --fetch-submodule-tags) argfun=add_submodule_tags;;
             --fetch-tag) argfun=add_main_tag;;
-            --fetch-tags) fetchTags=true;;
+            --fetch-tags) fetchSubmoduleTags[/]=true;;
             --builder) builder=true;;
             --no-add-path) noAddPath=true;;
             --root-dir) argfun=set_rootDir;;
@@ -127,6 +132,9 @@ for arg; do
                 key="/${key#/}"
                 tagsToFetch[$key]="${tagsToFetch[$key]-}${tagsToFetch[$key]:+ } $arg"
                 ;;
+            add_submodule_tags)
+                fetchSubmoduleTags[/${arg#/}]=true
+                ;;
             add_main_tag)
                 key="/"
                 tagsToFetch[$key]="${tagsToFetch[$key]-}${tagsToFetch[$key]:+ } $arg"
@@ -139,6 +147,9 @@ for arg; do
     fi
 done
 
+fetchTags="${fetchSubmoduleTags[/]-}"
+unset fetchSubmoduleTags[/]
+
 if test -z "$url"; then
     usage
 fi
@@ -316,7 +327,16 @@ clone(){
         init_submodules
     fi
 
+    for key in "${!fetchSubmoduleTags[@]}"; do
+        subpath="${key#/}"
+        echo "fetching all tags for submodule $subpath..." >&2
+        clean_git -C "$subpath" fetch origin 'refs/tags/*:refs/tags/*' || echo "warning: failed to fetch some tags" >&2
+    done
+
     for key in "${!tagsToFetch[@]}"; do
+        if [[ -n "${fetchSubmoduleTags[$key]-}" ]]; then
+            continue
+        fi
         subpath="${key#/}"
         echo "fetching specified tags${subpath:+ at submodule $subpath}..." >&2
         for tagToFetch in ${tagsToFetch[$key]}; do
