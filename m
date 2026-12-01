From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _2ship2harkinian: correct src .git cleanup
Date: Tue, 01 Dec 2026 09:42:18 +0000
Message-ID: <596034.patch.7288a00e0646@nixpkgs.nixlore.dev>
In-Reply-To: <596034@nixpkgs.nixlore.dev>
References: <596034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596034/commits/7288a00e0646fe94d3a290f5187e348d90036213
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `leaveDotGit` with `fetchgit`, or any of the options that
imply it -- notably including `fetchSubmodules` -- it's strongly
recommended to delete the `.git` directory entries before the FOD hash
is computed.  When there are submodules, there will be more than one
`.git` file or directory, so it's necessary to delete them all.

Fix the fetcher used for `_2ship2harkinian.src` to clean up all the
`.git` directory entries, not only the one at the root of the checkout.
---
 pkgs/by-name/_2/_2ship2harkinian/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix
index aba4d75269e4..af6dbc880265 100644
--- a/pkgs/by-name/_2/_2ship2harkinian/package.nix
+++ b/pkgs/by-name/_2/_2ship2harkinian/package.nix
@@ -125,7 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "2ship2harkinian";
     repo = "2ship2harkinian";
     tag = finalAttrs.version;
-    hash = "sha256-+8c6AolEjM7VDhlNTnMRoQMLze4DssARlHl33nJ1zM8=";
+    hash = "sha256-o/rT4BWq4YFYThyijXM29T9lspZQ07T/3GiSjTXRi24=";
     fetchSubmodules = true;
     deepClone = true;
     postFetch = ''
@@ -133,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
       git branch --show-current > GIT_BRANCH
       git rev-parse --short=7 HEAD > GIT_COMMIT_HASH
       (git describe --tags --abbrev=0 --exact-match HEAD 2>/dev/null || echo "") > GIT_COMMIT_TAG
-      rm -rf .git
+      find "$out" -name .git -exec rm -rf -- {} +
     '';
   };
 
