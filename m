From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] zotero: Fix x86_64-darwin build
Date: Fri, 23 Jan 2026 15:16:48 +0000
Message-ID: <483099.patch.035938e39f98@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099/commits/035938e39f98820df364bd93217baca4d2245200
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It complains on a build path that only triggers when the channel is not
`source`. This commit reverts back to `source`.
To avoid issues with the git hash, we just provide a valid hash filled
with zeroes.
---
 pkgs/by-name/zo/zotero/avoid-git.patch | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/avoid-git.patch b/pkgs/by-name/zo/zotero/avoid-git.patch
index 7bfed744434e..f0c6b4ffdeaf 100644
--- a/pkgs/by-name/zo/zotero/avoid-git.patch
+++ b/pkgs/by-name/zo/zotero/avoid-git.patch
@@ -1,16 +1,13 @@
 diff --git a/app/scripts/dir_build b/app/scripts/dir_build
-index 493288ad47..e357770ced 100755
+index 493288ad47..ccabb3722b 100755
 --- a/app/scripts/dir_build
 +++ b/app/scripts/dir_build
-@@ -84,9 +84,9 @@ else
- 	fi
- fi
+@@ -86,7 +86,7 @@ fi
  
--CHANNEL="source"
-+CHANNEL="release"
+ CHANNEL="source"
  
 -hash=$(git -C "$ROOT_DIR" rev-parse --short HEAD)
-+hash=""
++hash="0000000000000000000000000000000000000000"
  
  build_dir=$(mktemp -d)
  cleanup() { rm -rf "$build_dir"; }
