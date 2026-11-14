From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <647437+gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrb: fix build due to unused variable name
Date: Sat, 14 Nov 2026 10:54:27 +0000
Message-ID: <588074.patch.d15958090d6b@nixpkgs.nixlore.dev>
In-Reply-To: <588074@nixpkgs.nixlore.dev>
References: <588074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588074/commits/d15958090d6bfe5d4900688697659d69c19640d8
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vr/vrb/unused-but-set-variable.patch      | 32 ++++++++++++++++---
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vr/vrb/unused-but-set-variable.patch b/pkgs/by-name/vr/vrb/unused-but-set-variable.patch
index 43429255e8cd..eb3e0cf4bce7 100644
--- a/pkgs/by-name/vr/vrb/unused-but-set-variable.patch
+++ b/pkgs/by-name/vr/vrb/unused-but-set-variable.patch
@@ -1,6 +1,14 @@
---- a/vrb/src/bin/vbuf.c1	2011-06-13 22:14:24.000000000 +0200
-+++ b/vrb/src/bin/vbuf.c	2011-06-13 22:14:43.000000000 +0200
-@@ -426,7 +426,6 @@
+--- a/vrb/src/bin/vbuf.c
++++ b/vrb/src/bin/vbuf.c
+@@ -397,7 +397,6 @@ main (
+     double		max_smoothing		;
+ 
+     uint64_t		write_count		;
+-    uint64_t		read_count		;
+     uint64_t		old_write_count		;
+ 
+     int64_t		display_time		;
+@@ -426,7 +425,6 @@ main (
      int			opt_progress		;
      int			output_fd		;
      int			poll_time		;
@@ -8,7 +16,23 @@
      int			poll_write		;
      int			poll_read		;
  
-@@ -861,7 +860,7 @@
+@@ -453,7 +451,6 @@ main (
+ 
+     write_count		= 0;
+     old_write_count	= 0;
+-    read_count		= 0;
+     error_count		= 0;
+ 
+     opt_help		= 0;
+@@ -824,7 +821,6 @@ main (
+ 		//-- Handle normal returns.
+ 		else {
+ 		    vrb_give( io_buf, len );
+-		    read_count += len;
+ 		    continue;
+ 		}
+ 	    }
+@@ -861,7 +857,7 @@ main (
  	    poll_time = display_time - get_time_ms();
  	    if ( poll_time < 0 ) poll_time = 0;
  	}
