From: "Steve Dee" <steved424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgt: optionally allow building glusterfs backend This allows building tgt with the glusterfs backend, allowing tgt to export an image file on a glusterfs volume via direct use of the glusterfs API, rather than having to go via FUSE. Given that the upstream code for this seems never to have updated for a minor glusterfs API change ~2019, I'm guessing there are probably not many users! Therefore leaving disabled by default.
Date: Sun, 14 Sep 2025 16:02:34 +0000
Message-ID: <442935.patch.27fd9aeb74aa@nixpkgs.nixlore.dev>
In-Reply-To: <442935@nixpkgs.nixlore.dev>
References: <442935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442935/commits/27fd9aeb74aad5462b37b26b528ea683282135f4
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgt/glfs-api.patch | 76 ++++++++++++++++++++++++++++++
 pkgs/by-name/tg/tgt/package.nix    | 13 +++++
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/tg/tgt/glfs-api.patch

diff --git a/pkgs/by-name/tg/tgt/glfs-api.patch b/pkgs/by-name/tg/tgt/glfs-api.patch
new file mode 100644
index 000000000000..2d6b0385b05b
--- /dev/null
+++ b/pkgs/by-name/tg/tgt/glfs-api.patch
@@ -0,0 +1,76 @@
+diff -ur source/usr/bs_glfs.c source.hack/usr/bs_glfs.c
+--- source/usr/bs_glfs.c	1970-01-01 01:00:01.000000000 +0100
++++ source.hack/usr/bs_glfs.c	2025-09-06 21:31:31.694360700 +0100
+@@ -110,7 +110,7 @@
+ 			break;
+ 		}
+ 
+-		ret = glfs_pread(gfd, tmpbuf, length, offset, lu->bsoflags);
++		ret = glfs_pread(gfd, tmpbuf, length, offset, lu->bsoflags, NULL);
+ 
+ 		if (ret != length) {
+ 			set_medium_error(&result, &key, &asc);
+@@ -147,7 +147,7 @@
+ 			break;
+ 		}
+ 
+-		ret = glfs_pread(gfd, tmpbuf, length, offset, SEEK_SET);
++		ret = glfs_pread(gfd, tmpbuf, length, offset, SEEK_SET, NULL);
+ 
+ 		if (ret != length) {
+ 			set_medium_error(&result, &key, &asc);
+@@ -190,7 +190,7 @@
+ 			key = ILLEGAL_REQUEST;
+ 			asc = ASC_INVALID_FIELD_IN_CDB;
+ 		} else {
+-			glfs_fdatasync(gfd);
++			glfs_fdatasync(gfd, NULL, NULL);
+ 		}
+ 		break;
+ 	case WRITE_VERIFY:
+@@ -204,7 +204,7 @@
+ 		length = scsi_get_out_length(cmd);
+ 		write_buf = scsi_get_out_buffer(cmd);
+ write:
+-		ret = glfs_pwrite(gfd, write_buf, length, offset, lu->bsoflags);
++		ret = glfs_pwrite(gfd, write_buf, length, offset, lu->bsoflags, NULL, NULL);
+ 
+ 		if (ret == length) {
+ 			struct mode_pg *pg;
+@@ -222,7 +222,7 @@
+ 			}
+ 			if (((cmd->scb[0] != WRITE_6) && (cmd->scb[1] & 0x8)) ||
+ 			    !(pg->mode_data[0] & 0x04))
+-				glfs_fdatasync(gfd);
++				glfs_fdatasync(gfd, NULL, NULL);
+ 		} else
+ 			set_medium_error(&result, &key, &asc);
+ 
+@@ -258,7 +258,7 @@
+ 			}
+ 
+ 			ret = glfs_pwrite(gfd, tmpbuf, blocksize,
+-					offset, lu->bsoflags);
++					offset, lu->bsoflags, NULL, NULL);
+ 
+ 			if (ret != blocksize)
+ 				set_medium_error(&result, &key, &asc);
+@@ -273,7 +273,7 @@
+ 	case READ_16:
+ 		length = scsi_get_in_length(cmd);
+ 		ret = glfs_pread(gfd, scsi_get_in_buffer(cmd),
+-				length, offset, SEEK_SET);
++				length, offset, SEEK_SET, NULL);
+ 
+ 		if (ret != length) {
+ 			eprintf("Error on read %x %x", ret, length);
+@@ -299,7 +299,7 @@
+ 			break;
+ 		}
+ 
+-		ret = glfs_pread(gfd, tmpbuf, length, offset, lu->bsoflags);
++		ret = glfs_pread(gfd, tmpbuf, length, offset, lu->bsoflags, NULL);
+ 
+ 		if (ret != length)
+ 			set_medium_error(&result, &key, &asc);
+
diff --git a/pkgs/by-name/tg/tgt/package.nix b/pkgs/by-name/tg/tgt/package.nix
index 525a882ed0c0..8733b14f69bf 100644
--- a/pkgs/by-name/tg/tgt/package.nix
+++ b/pkgs/by-name/tg/tgt/package.nix
@@ -11,6 +11,8 @@
   lsof,
   makeWrapper,
   sg3_utils,
+  glusterfs,
+  enable-glusterfs ? false,
 }:
 
 stdenv.mkDerivation rec {
@@ -33,11 +35,17 @@ stdenv.mkDerivation rec {
   buildInputs = [
     systemd
     libaio
+  ]
+  ++ lib.optionals enable-glusterfs [
+    glusterfs
   ];
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
     "SD_NOTIFY=1"
+  ]
+  ++ lib.optionals enable-glusterfs [
+    "GLFS_BD=1"
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
@@ -54,11 +62,16 @@ stdenv.mkDerivation rec {
     "sysconfdir=${placeholder "out"}/etc"
   ];
 
+  patches = [
+    ./glfs-api.patch # https://github.com/fujita/tgt/pull/77
+  ];
+
   preConfigure = ''
     sed -i 's|/usr/bin/||' doc/Makefile
     sed -i 's|/usr/include/libaio.h|${libaio}/include/libaio.h|' usr/Makefile
     sed -i 's|/usr/include/sys/|${stdenv.cc.libc.dev}/include/sys/|' usr/Makefile
     sed -i 's|/usr/include/linux/|${stdenv.cc.libc.dev}/include/linux/|' usr/Makefile
+    sed -i 's|/usr/include/glusterfs|${glusterfs}/include/glusterfs|' usr/Makefile
   '';
 
   postInstall = ''
