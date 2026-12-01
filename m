From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/87] nixos/iso-image: make assembly independent of store hardlinks
Date: Tue, 01 Dec 2026 15:28:10 +0000
Message-ID: <596149.patch.959d8a58dcc8@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/959d8a58dcc8a3e73b3219c1659dd7ad137ee183
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (OpenAI gpt-6.1-sol)
---
 nixos/lib/make-iso9660-image.sh | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
index 5881195e461f..b7f8761481e7 100644
--- a/nixos/lib/make-iso9660-image.sh
+++ b/nixos/lib/make-iso9660-image.sh
@@ -9,13 +9,22 @@ escapeEquals() {
     echo "$1" | sed -e 's/\\/\\\\/g' -e 's/=/\\=/g'
 }
 
+# Stage independent file copies: NAR copying removes hardlinks, while store
+# optimisation can introduce them. Neither may affect the resulting ISO's
+# Rock Ridge link counts or file extents. Preserve symlinks, not hardlinks.
+mkdir staged
+stagedPaths=0
+
 # Queues an file/directory to be placed on the ISO.
 # An entry consists of a local source path (2) and
 # a destination path on the ISO (1).
 addPath() {
     target="$1"
     source="$2"
-    echo "$(escapeEquals "$target")=$(escapeEquals "$source")" >> pathlist
+    stagedSource="staged/$stagedPaths"
+    stagedPaths=$((stagedPaths + 1))
+    cp -R --reflink=auto --no-preserve=links "$source" "$stagedSource"
+    echo "$(escapeEquals "$target")=$(escapeEquals "$stagedSource")" >> pathlist
 }
 
 stripSlash "$bootImage"; bootImage="$res"
