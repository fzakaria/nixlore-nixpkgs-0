From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tup: unbreak on darwin
Date: Sun, 16 Aug 2026 15:03:33 +0000
Message-ID: <553346.patch.5261ff24c0aa@nixpkgs.nixlore.dev>
In-Reply-To: <553346@nixpkgs.nixlore.dev>
References: <553346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553346/commits/5261ff24c0aab6881c4141f8eec0cc3ebdf9ee53
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current readdirplus patch applies the workaround unconditionally,
so it failed to compile against the fuse2 API that the macFUSE stubs
provide on darwin, where `FUSE_CAP_READDIRPLUS` does not exist.
Upstream has since merged the fix guarded by `#ifdef FUSE3`, so fetch
that commit instead
(https://github.com/gittup/tup/commit/b131d82bf31bdbe159b8b26cc812e7b7b3fc33e0).

Assisted-by: Claude Code (Claude Fable 5)
---
 .../by-name/tu/tup/fix_newer_fuse3_file_reads.patch | 13 -------------
 pkgs/by-name/tu/tup/package.nix                     | 10 +++++++---
 2 files changed, 7 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/by-name/tu/tup/fix_newer_fuse3_file_reads.patch

diff --git a/pkgs/by-name/tu/tup/fix_newer_fuse3_file_reads.patch b/pkgs/by-name/tu/tup/fix_newer_fuse3_file_reads.patch
deleted file mode 100644
index c0191b4429a7..000000000000
--- a/pkgs/by-name/tu/tup/fix_newer_fuse3_file_reads.patch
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
index 0b845600a385..6ec6ba931e1c 100644
--- a/pkgs/by-name/tu/tup/package.nix
+++ b/pkgs/by-name/tu/tup/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   fuse3,
   macfuse-stubs,
   pkg-config,
@@ -41,8 +42,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./fusermount-setuid.patch
-    # Taken from https://github.com/gittup/tup/issues/518#issuecomment-3014825681
-    ./fix_newer_fuse3_file_reads.patch
+    # Fixes file reads with fuse >= 3.17.1, https://github.com/gittup/tup/issues/518
+    (fetchpatch {
+      name = "disable-FUSE_CAP_READDIRPLUS.patch";
+      url = "https://github.com/gittup/tup/commit/b131d82bf31bdbe159b8b26cc812e7b7b3fc33e0.patch";
+      hash = "sha256-rgvpMbzN8CpMCSdzm4nUhcCR/yUNVdjI/XL05RMkf1Y=";
+    })
   ];
 
   configurePhase = ''
@@ -106,6 +111,5 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gittup.org/tup/";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
