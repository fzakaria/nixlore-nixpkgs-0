From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nix-prefetch-git: remove the now-redundant FETCH_HEAD tag naming
Date: Sun, 06 Dec 2026 17:47:45 +0000
Message-ID: <598390.patch.1f861f5e504b@nixpkgs.nixlore.dev>
In-Reply-To: <598390@nixpkgs.nixlore.dev>
References: <598390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598390/commits/1f861f5e504be3920e8679e7758fcd2788816dda
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7940a2f1849d27a9c7ca3fa90df68f2a7ecacac2)
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 5bcdc0948253..17844e1f2990 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -308,13 +308,6 @@ clone(){
         clean_git fetch origin 'refs/tags/*:refs/tags/*' || echo "warning: failed to fetch some tags" >&2
     fi
 
-    # Name tag "$ref" to make `git describe` work reproducibly in `NIX_PREFETCH_GIT_CHECKOUT_HOOK`.
-    # Name only when not leaving `.git` for compatibility purposes.
-    if [[ "$ref" =~ ^refs/tags/ ]] && [[ -z "$leaveDotGit" ]]; then
-        echo "refer to FETCH_HEAD as its original name $ref"
-        clean_git update-ref "$ref" FETCH_HEAD
-    fi
-
     # Checkout linked sources.
     if test -n "$fetchSubmodules"; then
         init_submodules
