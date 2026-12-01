From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lighthouse-bk64: correct src .git cleanup
Date: Tue, 01 Dec 2026 09:10:32 +0000
Message-ID: <596026.patch.bce687e6aaaf@nixpkgs.nixlore.dev>
In-Reply-To: <596026@nixpkgs.nixlore.dev>
References: <596026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596026/commits/bce687e6aaafe411f163b149aa73d7c0146fcc03
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `leaveDotGit` with `fetchgit`, or any of the options that
imply it -- notably including `fetchSubmodules` -- it's strongly
recommended to delete the `.git` directory entries before the FOD hash
is computed.  When there are submodules, there will be more than one
`.git` file or directory, so it's necessary to delete them all.

Fix the fetcher used for `lighthouse-bk64.src` to clean up all the
`.git` directory entries, not only the one at the root of the checkout.
---
 pkgs/by-name/li/lighthouse-bk64/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lighthouse-bk64/package.nix b/pkgs/by-name/li/lighthouse-bk64/package.nix
index 392aecbbe1fc..026cbc3d4d58 100644
--- a/pkgs/by-name/li/lighthouse-bk64/package.nix
+++ b/pkgs/by-name/li/lighthouse-bk64/package.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "HarbourMasters";
     repo = "lighthouse";
     tag = finalAttrs.version;
-    hash = "sha256-lAeVGOxBSNo2EAXiysNscx08hv+LONsNXNS6X042Zb0=";
+    hash = "sha256-UtAXNNQnV1V3GtV3q9hRLYd0NABERA/7lZNEwPeu31s=";
     fetchSubmodules = true;
     deepClone = true;
     postFetch = ''
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
       git branch --show-current > GIT_BRANCH
       git rev-parse --short=7 HEAD > GIT_COMMIT_HASH
       (git describe --tags --abbrev=0 --exact-match HEAD 2>/dev/null || echo "") > GIT_COMMIT_TAG
-      rm -rf .git
+      find "$out" -name .git -exec rm -rf -- {} +
     '';
   };
 
