From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] gn: src: ensure .git is always cleared with postCheckout
Date: Mon, 07 Dec 2026 02:00:08 +0000
Message-ID: <598551.patch.1dbde3399044@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551/commits/1dbde339904460a14d0538febf62500846315156
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gn/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 3cc315badcd7..c9a93164e956 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -25,14 +25,22 @@ stdenv.mkDerivation {
   src = fetchgit {
     url = "https://gn.googlesource.com/gn";
     inherit rev hash;
-    leaveDotGit = true;
+    leaveDotGit = false;
     deepClone = true;
-    postFetch = ''
-      cd "$out"
+    # deepClone used to imply fetchTags in nix-prefetch-git (fetchgit)'s implementation.
+    # Such behaviour was dropped when leaveDotGit == false following the introduction of postCheckout.
+    # `git describe` need tags when the tag is not specified,
+    # so set manually.
+    # TODO(@ShamrockLee): Count the revision without `git describe` and disable fetchTags.
+    fetchTags = true;
+    postCheckout = ''
+      pushd "$out"
       mkdir .nix-files
       git rev-parse --short=12 HEAD > .nix-files/REV_SHORT
       git describe --match initial-commit | cut -d- -f3 > .nix-files/REV_NUM
-      find "$out" -name .git -print0 | xargs -0 rm -rf
+      cat .nix-files/REV_NUM
+      rm -rf .git
+      popd
     '';
   };
 
