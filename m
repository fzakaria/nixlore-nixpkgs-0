From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unblob: skip btrfs_stream handler test
Date: Sun, 13 Sep 2026 02:26:42 +0000
Message-ID: <562747.patch.8c3d92456074@nixpkgs.nixlore.dev>
In-Reply-To: <562747@nixpkgs.nixlore.dev>
References: <562747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562747/commits/8c3d924560744348d513305a1c5fb528cc5943b8
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same landlock EXDEV failure the romfs and yaffs tests are already skipped
for, this time on a rename rather than a hardlink: the sandbox's ruleset
does not handle LANDLOCK_ACCESS_FS_REFER, so moving a file to a different
parent directory is denied.

unblob still needs #562745 and #560839 to build.

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/by-name/un/unblob/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
index 171e5937be53..316bed2e2f09 100644
--- a/pkgs/by-name/un/unblob/package.nix
+++ b/pkgs/by-name/un/unblob/package.nix
@@ -128,9 +128,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "test_all_handlers[filesystem.extfs]"
     # regression in erofs-utils 1.9 https://github.com/onekey-sec/unblob/commit/c7c9f20dd871a5694d41a95ca3041eb0c98e257a
     "test_all_handlers[filesystem.android.erofs]"
-    # unblob's landlock sandbox denies hardlinks within the extract dir (EXDEV). https://github.com/onekey-sec/unblob/issues/1210
+    # unblob's landlock sandbox denies hardlinks and renames within the extract dir (EXDEV). https://github.com/onekey-sec/unblob/issues/1210
     "test_all_handlers[filesystem.romfs]"
     "test_all_handlers[filesystem.yaffs]"
+    "test_all_handlers[filesystem.btrfs_stream]"
   ];
 
   passthru = {
