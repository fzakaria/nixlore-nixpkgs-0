From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] sunshine: fix hash refresh in update script
Date: Fri, 25 Sep 2026 21:45:37 +0000
Message-ID: <566972.patch.869e7ff51d73@nixpkgs.nixlore.dev>
In-Reply-To: <566972@nixpkgs.nixlore.dev>
References: <566972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566972/commits/869e7ff51d73c21567b2d47476e32eae5b2b1b5f
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 606402b8907604da1233237bc30401f636067faa)
---
 pkgs/by-name/su/sunshine/updater.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/updater.sh b/pkgs/by-name/su/sunshine/updater.sh
index 99e063be5310..423de968351e 100755
--- a/pkgs/by-name/su/sunshine/updater.sh
+++ b/pkgs/by-name/su/sunshine/updater.sh
@@ -50,7 +50,7 @@ log "src hash: $src_hash"
 log "Patching src hash in $package_nix"
 # The src fetchFromGitHub is the only one with fetchSubmodules; anchor on it so
 # we don't touch the ffmpeg or npmDepsHash entries. sed -z spans newlines.
-sed -i -zE "s#hash = \"sha256-[A-Za-z0-9+/=]+\"(\\s*fetchSubmodules = true;)#hash = \"$src_hash\"\\1#" "$package_nix"
+sed -i -zE "s#hash = \"sha256-[A-Za-z0-9+/=]+\";(\\s*fetchSubmodules = true;)#hash = \"$src_hash\";\\1#" "$package_nix"
 
 if ! grep -q "$src_hash" "$package_nix"; then
     echo "ERROR: failed to write src hash into $package_nix" >&2
@@ -84,7 +84,7 @@ log "build-deps tag: $build_deps_tag"
 prefetch_unpacked_sri() {
     local raw
     raw=$(nix-prefetch-url --unpack --type sha256 "$1")
-    nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$raw"
+    nix-hash --type sha256 --to-sri "$raw"
 }
 
 ffmpeg_url() {
