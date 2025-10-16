From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libarchive: 3.8.1 -> 3.8.2
Date: Thu, 16 Oct 2025 14:05:11 +0000
Message-ID: <452612.patch.6d08a85d4226@nixpkgs.nixlore.dev>
In-Reply-To: <452612@nixpkgs.nixlore.dev>
References: <452612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452612/commits/6d08a85d42263e0d0e69ce261de6dea659c7ad9c
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removed patches both have had their relevant changes merged by
upstream.

Changes: https://github.com/libarchive/libarchive/releases/tag/v3.8.2
Signed-off-by: Samuel Dionne-Riel <samuel.dionne-riel@cyberus-technology.de>
---
 .../fix-darwin-tmpdir-handling.patch          | 22 -------------------
 pkgs/by-name/li/libarchive/package.nix        | 19 ++--------------
 2 files changed, 2 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/li/libarchive/fix-darwin-tmpdir-handling.patch

diff --git a/pkgs/by-name/li/libarchive/fix-darwin-tmpdir-handling.patch b/pkgs/by-name/li/libarchive/fix-darwin-tmpdir-handling.patch
deleted file mode 100644
index 3e88c15dbdf2..000000000000
--- a/pkgs/by-name/li/libarchive/fix-darwin-tmpdir-handling.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From 87bbe8ec8d343c70ae42ccb9606ec80ad73ceffb Mon Sep 17 00:00:00 2001
-From: Emily <hello@emily.moe>
-Date: Tue, 29 Jul 2025 16:53:15 +0100
-Subject: [PATCH] Fix setup_mac_metadata when TMPDIR does not end with a slash
-
----
- libarchive/archive_read_disk_entry_from_file.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/libarchive/archive_read_disk_entry_from_file.c b/libarchive/archive_read_disk_entry_from_file.c
-index 19d049770b..87389642db 100644
---- a/libarchive/archive_read_disk_entry_from_file.c
-+++ b/libarchive/archive_read_disk_entry_from_file.c
-@@ -364,7 +364,7 @@ setup_mac_metadata(struct archive_read_disk *a,
- 		tempdir = _PATH_TMP;
- 	archive_string_init(&tempfile);
- 	archive_strcpy(&tempfile, tempdir);
--	archive_strcat(&tempfile, "tar.md.XXXXXX");
-+	archive_strcat(&tempfile, "/tar.md.XXXXXX");
- 	tempfd = mkstemp(tempfile.s);
- 	if (tempfd < 0) {
- 		archive_set_error(&a->archive, errno,
diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index a6034a421eaa..f0bfd5355b44 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -6,7 +6,6 @@
   attr,
   autoreconfHook,
   bzip2,
-  fetchpatch,
   glibcLocalesUtf8,
   lzo,
   openssl,
@@ -32,29 +31,15 @@
 assert xarSupport -> libxml2 != null;
 stdenv.mkDerivation (finalAttrs: {
   pname = "libarchive";
-  version = "3.8.1";
+  version = "3.8.2";
 
   src = fetchFromGitHub {
     owner = "libarchive";
     repo = "libarchive";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KN5SvQ+/g/OOa+hntMX3D8p5IEWO0smke5WK+DwrOH0=";
+    hash = "sha256-s7duwuNFyYq8obTS3qc6JewJ9f8LJhItlEx8wxnMgwk=";
   };
 
-  patches = [
-    # https://github.com/libarchive/libarchive/pull/2689
-    # Remove after next release.
-    (fetchpatch {
-      url = "https://github.com/libarchive/libarchive/commit/489d0b8e2f1fafd3b7ebf98f389ca67462c34651.patch?full_index=1";
-      hash = "sha256-r+tSJ+WA0VKCjg+8MfS5/RqcB+aAMZ2dK0YUh+U1q78=";
-    })
-    # Fix the tests on Darwin when `$TMPDIR` does not end with a slash
-    # and its parent directory is not writable by the build user, as on
-    # Nix ≥ 2.30.0 and Lix ≥ 2.91.2, ≥ 2.92.2, ≥ 2.93.1.
-    # <https://github.com/libarchive/libarchive/pull/2708>
-    ./fix-darwin-tmpdir-handling.patch
-  ];
-
   outputs = [
     "out"
     "lib"
