From: "Parthiv Krishna" <nixpkgs@parthiv.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] homepage-dashboard: add --no-ext-diff to update.sh
Date: Fri, 26 Sep 2025 02:24:25 +0000
Message-ID: <446212.patch.8071be7ad675@nixpkgs.nixlore.dev>
In-Reply-To: <446212@nixpkgs.nixlore.dev>
References: <446212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446212/commits/8071be7ad675baad4716a34bb4fb3ac4939ddea8
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script uses a `git diff` to generate a patch
file. The `--no-ext-diff` flag bypasses external diff
drivers to avoid creating invalid patches.
---
 pkgs/by-name/ho/homepage-dashboard/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/update.sh b/pkgs/by-name/ho/homepage-dashboard/update.sh
index 0c39ecc6e158..b18faed937bb 100755
--- a/pkgs/by-name/ho/homepage-dashboard/update.sh
+++ b/pkgs/by-name/ho/homepage-dashboard/update.sh
@@ -23,7 +23,7 @@ generate_patch() {
     pnpm patch-commit node_modules/.pnpm_patches/next*
 
     git add -A .
-    git diff -p --staged > ../prerender_cache_path.patch
+    git diff -p --staged --no-ext-diff > ../prerender_cache_path.patch
 
     popd
     rm -rf src
