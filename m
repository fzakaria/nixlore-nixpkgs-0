From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tup: fuse readirplus patch
Date: Wed, 23 Jul 2025 00:03:43 +0000
Message-ID: <427602.patch.c0c273d26422@nixpkgs.nixlore.dev>
In-Reply-To: <427602@nixpkgs.nixlore.dev>
References: <427602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427602/commits/c0c273d2642225126aaa7f048cf63ece511669f8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gittup/tup/issues/518
---
 pkgs/by-name/tu/tup/fuse_fs.patch | 13 +++++++++++++
 pkgs/by-name/tu/tup/package.nix   |  6 +++++-
 2 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/tu/tup/fuse_fs.patch

diff --git a/pkgs/by-name/tu/tup/fuse_fs.patch b/pkgs/by-name/tu/tup/fuse_fs.patch
new file mode 100644
index 000000000000..c0191b4429a7
--- /dev/null
+++ b/pkgs/by-name/tu/tup/fuse_fs.patch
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
diff --git a/pkgs/by-name/tu/tup/package.nix b/pkgs/by-name/tu/tup/package.nix
index 88d66c069e4b..5d636c0b2db6 100644
--- a/pkgs/by-name/tu/tup/package.nix
+++ b/pkgs/by-name/tu/tup/package.nix
@@ -35,7 +35,10 @@ stdenv.mkDerivation rec {
     sqlite
   ];
 
-  patches = [ ./fusermount-setuid.patch ];
+  patches = [
+    ./fusermount-setuid.patch
+    ./fuse_fs.patch
+  ];
 
   configurePhase = ''
     substituteInPlace  src/tup/link.sh --replace-fail '`git describe' '`echo ${version}'
@@ -95,5 +98,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     maintainers = with maintainers; [ ehmry ];
     platforms = platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
