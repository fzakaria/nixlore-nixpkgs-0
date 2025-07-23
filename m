From: "otherthanemry" <emery+otherthanehmry@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/tu/tup/package.nix
Date: Wed, 23 Jul 2025 00:03:44 +0000
Message-ID: <427602.patch.93fe7025b4f3@nixpkgs.nixlore.dev>
In-Reply-To: <427602@nixpkgs.nixlore.dev>
References: <427602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427602/commits/93fe7025b4f3cbab2b9eb781ebdf3a51061e0b95
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 .../by-name/tu/tup/fix_newer_fuse3_file_reads.patch | 13 +++++++++++++
 pkgs/by-name/tu/tup/fuse_fs.patch                   | 13 -------------
 pkgs/by-name/tu/tup/package.nix                     |  3 ++-
 3 files changed, 15 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/tu/tup/fix_newer_fuse3_file_reads.patch
 delete mode 100644 pkgs/by-name/tu/tup/fuse_fs.patch

diff --git a/pkgs/by-name/tu/tup/fix_newer_fuse3_file_reads.patch b/pkgs/by-name/tu/tup/fix_newer_fuse3_file_reads.patch
new file mode 100644
index 000000000000..c0191b4429a7
--- /dev/null
+++ b/pkgs/by-name/tu/tup/fix_newer_fuse3_file_reads.patch
@@ -0,0 +1,13 @@
+diff --git a/src/tup/server/fuse_fs.c b/src/tup/server/fuse_fs.c
+index cd121630..5adf6f5f 100644
+--- a/src/tup/server/fuse_fs.c
++++ b/src/tup/server/fuse_fs.c
+@@ -1480,7 +1480,7 @@ static void *tup_fs_init(struct fuse_conn_info *conn, struct fuse_config *cfg)
+ static void *tup_fs_init(struct fuse_conn_info *conn)
+ #endif
+ {
+-	(void) conn;
++	conn->want = conn->want & ~FUSE_CAP_READDIRPLUS;
+ #ifdef FUSE3
+ 	(void) cfg;
+ #endif
diff --git a/pkgs/by-name/tu/tup/fuse_fs.patch b/pkgs/by-name/tu/tup/fuse_fs.patch
deleted file mode 100644
index c0191b4429a7..000000000000
--- a/pkgs/by-name/tu/tup/fuse_fs.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/tup/server/fuse_fs.c b/src/tup/server/fuse_fs.c
-index cd121630..5adf6f5f 100644
---- a/src/tup/server/fuse_fs.c
-+++ b/src/tup/server/fuse_fs.c
-@@ -1480,7 +1480,7 @@ static void *tup_fs_init(struct fuse_conn_info *conn, struct fuse_config *cfg)
- static void *tup_fs_init(struct fuse_conn_info *conn)
- #endif
- {
--	(void) conn;
-+	conn->want = conn->want & ~FUSE_CAP_READDIRPLUS;
- #ifdef FUSE3
- 	(void) cfg;
- #endif
diff --git a/pkgs/by-name/tu/tup/package.nix b/pkgs/by-name/tu/tup/package.nix
index 5d636c0b2db6..c7731bbf7100 100644
--- a/pkgs/by-name/tu/tup/package.nix
+++ b/pkgs/by-name/tu/tup/package.nix
@@ -37,7 +37,8 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./fusermount-setuid.patch
-    ./fuse_fs.patch
+    # Taken from https://github.com/gittup/tup/issues/518#issuecomment-3014825681
+    ./fix_newer_fuse3_file_reads.patch
   ];
 
   configurePhase = ''
