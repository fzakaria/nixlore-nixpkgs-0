From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] super-productivity: isolate temporary npm caches
Date: Sun, 22 Nov 2026 08:20:04 +0000
Message-ID: <591637.patch.31bc729adec2@nixpkgs.nixlore.dev>
In-Reply-To: <591637@nixpkgs.nixlore.dev>
References: <591637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591637/commits/31bc729adec24c24100fe139d212ccaa6ae037a5
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a fresh cache per lockfile so builds with a shared temporary directory do not copy and delete pre-existing files.

Assisted-by: Claude-Code:GPT-6.2
Assisted-by: Claude-Code:GLM-5.3
---
 pkgs/by-name/su/super-productivity/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index bd4eb650d7f6..7fad6a620bd7 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -57,10 +57,11 @@ buildNpmPackage (finalAttrs: {
       buildPhase = ''
         mkdir -p $out
         find -name package-lock.json | sort | while read -r lockfile; do
-          prefetch-npm-deps $lockfile /tmp/cache
+          cacheDir=$(mktemp -d)
+          prefetch-npm-deps "$lockfile" "$cacheDir"
           # Merge output
-          rsync -a /tmp/cache/ $out
-          rm -rf /tmp/cache
+          rsync -a "$cacheDir/" "$out"
+          rm -rf "$cacheDir"
         done
         # Ensure that the root package-lock.json is placed in the output.
         # This means only the root lockfile is checked for consistancy,
