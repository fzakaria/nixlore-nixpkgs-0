From: "Ian Kerins" <git@isk.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invidious: 2.20250913.0 -> 2.20260207.0
Date: Sun, 08 Feb 2026 06:54:55 +0000
Message-ID: <488234.patch.03e0392f5c9a@nixpkgs.nixlore.dev>
In-Reply-To: <488234@nixpkgs.nixlore.dev>
References: <488234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488234/commits/03e0392f5c9a873ccaa69b4f81290e9110769b9f
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/iv-org/invidious/releases/tag/v2.20260207.0

Fixes various problems, like restoring the ability to view channels.
---
 pkgs/by-name/in/invidious/package.nix   | 4 +++-
 pkgs/by-name/in/invidious/update.sh     | 2 +-
 pkgs/by-name/in/invidious/versions.json | 8 ++++----
 3 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
index d01f5bf3406a..b74d93c8dbfa 100644
--- a/pkgs/by-name/in/invidious/package.nix
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -48,11 +48,12 @@ crystal.buildCrystalPackage rec {
       branchTemplate = ''{{ "#{`git branch | sed -n '/* /s///p'`.strip}" }}'';
       commitTemplate = ''{{ "#{`git rev-list HEAD --max-count=1 --abbrev-commit`.strip}" }}'';
       versionTemplate = ''{{ "#{`git log -1 --format=%ci | awk '{print $1}' | sed s/-/./g`.strip}" }}'';
+      tagTemplate = ''{{ "#{`git tag --points-at HEAD`.strip}" }}'';
       # This always uses the latest commit which invalidates the cache even if
       # the assets were not changed
       assetCommitTemplate = ''{{ "#{`git rev-list HEAD --max-count=1 --abbrev-commit -- assets`.strip}" }}'';
 
-      inherit (versions.invidious) commit date;
+      inherit (versions.invidious) commit date version;
     in
     ''
       for d in ${videojs}/*; do ln -s "$d" assets/videojs; done
@@ -63,6 +64,7 @@ crystal.buildCrystalPackage rec {
           --replace-fail ${lib.escapeShellArg branchTemplate} '"master"' \
           --replace-fail ${lib.escapeShellArg commitTemplate} '"${commit}"' \
           --replace-fail ${lib.escapeShellArg versionTemplate} '"${date}"' \
+          --replace-fail ${lib.escapeShellArg tagTemplate} '"v${version}"' \
           --replace-fail ${lib.escapeShellArg assetCommitTemplate} '"${commit}"'
 
       # Patch the assets and locales paths to be absolute
diff --git a/pkgs/by-name/in/invidious/update.sh b/pkgs/by-name/in/invidious/update.sh
index a23cc7de0cfe..848a6a9010ea 100755
--- a/pkgs/by-name/in/invidious/update.sh
+++ b/pkgs/by-name/in/invidious/update.sh
@@ -51,7 +51,7 @@ json_set '.invidious.date' "$date"
 json_set '.invidious.commit' "$commit"
 json_set '.invidious.version' "$new_version"
 
-new_hash=$(nix-prefetch -I 'nixpkgs=../../../..' "$pkg")
+new_hash=$(nix-prefetch -I 'nixpkgs=../../..' "$pkg")
 json_set '.invidious.hash' "$new_hash"
 
 # fetch video.js dependencies
diff --git a/pkgs/by-name/in/invidious/versions.json b/pkgs/by-name/in/invidious/versions.json
index 01843afce6dc..ada973e791ab 100644
--- a/pkgs/by-name/in/invidious/versions.json
+++ b/pkgs/by-name/in/invidious/versions.json
@@ -1,9 +1,9 @@
 {
   "invidious": {
-    "hash": "sha256-tVytYxFcHnGhI5mdZhZk9NBp++8q9PGdYbl8H6j7dAE=",
-    "version": "2.20250913.0",
-    "date": "2025.09.13",
-    "commit": "cf019e3b"
+    "hash": "sha256-tACx4+HqouftDalZlrurS75gYvS02qnmxQoL91YfTjg=",
+    "version": "2.20260207.0",
+    "date": "2026.02.07",
+    "commit": "118d6356"
   },
   "videojs": {
     "hash": "sha256-jED3zsDkPN8i6GhBBJwnsHujbuwlHdsVpVqa1/pzSH4="
