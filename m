From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nix-prefetch-git: name the tag ref when fetching
Date: Tue, 17 Nov 2026 18:17:22 +0000
Message-ID: <589603.patch.146079bfd196@nixpkgs.nixlore.dev>
In-Reply-To: <589603@nixpkgs.nixlore.dev>
References: <589603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589603/commits/146079bfd19681722eca2a4ce32d9b2645b4be15
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/nix-prefetch-git | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index c3187c81ab3c..5bcdc0948253 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -205,7 +205,14 @@ checkout_hash(){
             fetchTargetArgs+=("$refspec")
         fi
     else
-        fetchTargetArgs=(--depth=1 origin "$hash")
+        fetchTargetArgs=(--depth=1 origin)
+        # Name tag "$ref" to make `git describe` work reproducibly in `NIX_PREFETCH_GIT_CHECKOUT_HOOK`.
+        # but only when not leaving `.git` for hash compatibility.
+        if [[ -z "$leaveDotGit" ]]; then
+            fetchTargetArgs+=("$refspec")
+        else
+            fetchTargetArgs+=("$hash")
+        fi
     fi
     if ! clean_git fetch "${fetchTagsArgs[@]}" ${builder:+--progress} "${fetchTargetArgs[@]}"; then
         echo "ERROR: \`git fetch' failed." >&2
@@ -251,9 +258,16 @@ checkout_ref(){
         ref=$(ref_from_hash "$hash")
     fi
 
+    local refspec
+    if [[ -z "$leaveDotGit" ]] && [[ "$ref" =~ ^refs/tags ]]; then
+        refspec="+$ref:$ref"
+    else
+        refspec="$ref"
+    fi
+
     if test -n "$ref"; then
         # --depth option is ignored on http repository.
-        clean_git fetch ${builder:+--progress} --depth 1 origin +"$ref" || return 1
+        clean_git fetch ${builder:+--progress} --depth 1 origin "$refspec" || return 1
         clean_git checkout -b "$branchName" FETCH_HEAD || return 1
     else
         return 1
