From: "Thomas" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Patch: Remove patch that was already fixed upstream
Date: Fri, 21 Aug 2026 20:22:10 +0000
Message-ID: <555190.patch.1b1f021499c6@nixpkgs.nixlore.dev>
In-Reply-To: <555190@nixpkgs.nixlore.dev>
References: <555190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555190/commits/1b1f021499c6e1e0ce13e48a98e1966f6fb1cce9
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/fix-x86_64-darwin.patch | 13 -------------
 1 file changed, 13 deletions(-)
 delete mode 100644 pkgs/by-name/zo/zotero/fix-x86_64-darwin.patch

diff --git a/pkgs/by-name/zo/zotero/fix-x86_64-darwin.patch b/pkgs/by-name/zo/zotero/fix-x86_64-darwin.patch
deleted file mode 100644
index e8ffe53513a7..000000000000
--- a/pkgs/by-name/zo/zotero/fix-x86_64-darwin.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/app/mac/set-channel-prefs-channel b/app/mac/set-channel-prefs-channel
-index 2431837584..ab85d7e5c0 100755
---- a/app/mac/set-channel-prefs-channel
-+++ b/app/mac/set-channel-prefs-channel
-@@ -19,7 +19,7 @@ binary=$1
- from_channel=$2
- to_channel=$3
- # `strings` has a 4-character minimum by default, but we need 3 for 'dev'
--strings_cmd="strings -n 3"
-+strings_cmd="strings -n 3 -arch all"
-
- if [ ${#to_channel} -gt 7 ]; then
-        echo "Channel length cannot exceed 7 characters -- aborting" >&2
