From: "Alyssa Evans" <alyda@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tracy: fix Darwin build by making CPM cache writable
Date: Tue, 28 Oct 2025 04:33:43 +0000
Message-ID: <456371.patch.e4abc7be81d4@nixpkgs.nixlore.dev>
In-Reply-To: <456371@nixpkgs.nixlore.dev>
References: <456371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456371/commits/e4abc7be81d408123ccafd970964d76e05113092
X-GitHub-Login: alycda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin sandbox is stricter than Linux about write permissions.
CPM needs to manage the cache directory during configure, which
fails on Darwin when the copied cache is read-only.

Fix by explicitly making the cache writable on Darwin platforms.

Fixes Darwin build failures in PR #428369
---
 pkgs/by-name/tr/tracy/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
index ad1a183eae9b..804d76643e45 100644
--- a/pkgs/by-name/tr/tracy/package.nix
+++ b/pkgs/by-name/tr/tracy/package.nix
@@ -67,6 +67,11 @@ stdenv.mkDerivation rec {
     mkdir -p $sourceRoot/cpm_source_cache
     cp -r --no-preserve=mode ${cpmSourceCache}/. $sourceRoot/cpm_source_cache
 
+    # Darwin's sandbox requires explicit write permissions for CPM to manage the cache
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      chmod -R u+w $sourceRoot/cpm_source_cache
+    ''}
+
     # Manually apply the patches, that would have been applied to the downloaded source
     # We need to do that here, because in the cpmSourceCache we don't know about these patches yet
     patch -d $sourceRoot/cpm_source_cache/imgui/NIX_ORIGIN_HASH_STUB/ -p1 < $sourceRoot/cmake/imgui-emscripten.patch
