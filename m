From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] {_7zz,_7zip-zstd}/setup-hook.sh: don't extract alternate streams
Date: Fri, 11 Sep 2026 02:40:54 +0000
Message-ID: <562093.patch.cefab2e4aad8@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093/commits/cefab2e4aad8dfb7a2481c73af6e5c7f9dca619d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.dmg files may contain files on APFS or HFS volumes with additional
metadata.

These "alternate streams" of metadata are extracted by 7z as actual
files with names like `file:com.apple.provenance`. These files are not
treated by macOS as actual on-file metadata, so unless some other
program post-processes them with `xattr`, they don't serve their
supposed goal.

Moreover, these files are actively harmful: they violate .app bundle
seals, which results in signature check and startup failures for
affected apps.

Ideally, Nix NAR would carry this additional on-file metadata, but it
doesn't. So it's better to just avoid extracting these files, which is
done with `-sns-` option here.

Fixes #561556
---
 pkgs/by-name/_7/_7zip-zstd/setup-hook.sh | 2 +-
 pkgs/by-name/_7/_7zz/setup-hook.sh       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_7/_7zip-zstd/setup-hook.sh b/pkgs/by-name/_7/_7zip-zstd/setup-hook.sh
index 565ef8816774..fb1db735eaaa 100644
--- a/pkgs/by-name/_7/_7zip-zstd/setup-hook.sh
+++ b/pkgs/by-name/_7/_7zip-zstd/setup-hook.sh
@@ -8,5 +8,5 @@ _try7zip() {
 
 _tryUnpackDmg() {
   if ! [[ $curSrc =~ \.dmg$ ]]; then return 1; fi
-  7z x "$curSrc"
+  7z x -sns- "$curSrc"
 }
diff --git a/pkgs/by-name/_7/_7zz/setup-hook.sh b/pkgs/by-name/_7/_7zz/setup-hook.sh
index 97f2cc8a7694..89b81f725660 100644
--- a/pkgs/by-name/_7/_7zz/setup-hook.sh
+++ b/pkgs/by-name/_7/_7zz/setup-hook.sh
@@ -1,5 +1,5 @@
 unpackCmdHooks+=(_tryUnpackDmg)
 _tryUnpackDmg() {
     if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi
-    7zz x "$curSrc"
+    7zz x -sns- "$curSrc"
 }
