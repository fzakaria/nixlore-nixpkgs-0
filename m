From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] links2: import Fedora patch to fix build with gcc16
Date: Tue, 06 Oct 2026 16:32:40 +0000
Message-ID: <570934.patch.923a37868149@nixpkgs.nixlore.dev>
In-Reply-To: <570934@nixpkgs.nixlore.dev>
References: <570934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570934/commits/923a378681494ade06c366f739be449f88d47c63
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/links2/gcc-16.patch | 19 +++++++++++++++++++
 pkgs/by-name/li/links2/package.nix  |  3 ++-
 2 files changed, 21 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/links2/gcc-16.patch

diff --git a/pkgs/by-name/li/links2/gcc-16.patch b/pkgs/by-name/li/links2/gcc-16.patch
new file mode 100644
index 000000000000..1149c8fd3840
--- /dev/null
+++ b/pkgs/by-name/li/links2/gcc-16.patch
@@ -0,0 +1,19 @@
+Description: Fix FTBFS with GCC 16
+Bug-Debian: https://bugs.debian.org/1128763
+Origin: vendor, https://src.fedoraproject.org/rpms/links/c/e1c0e9e73ba04d2512ea9307750bf0081f8379b7
+Author: Filipe Rosset <rosset.filipe@gmail.com>
+Last-Update: 2026-03-24
+
+--- a/ftp.c
++++ b/ftp.c
+@@ -768,7 +768,8 @@
+ } while (0)
+ 		A(ftp_head);
+ 		ud = stracpy(get_url_data(c->url));
+-		if (strchr(cast_const_char ud, POST_CHAR)) *strchr(cast_const_char ud, POST_CHAR) = 0;
++		char *p;
++		if ((p = (char *)strchr(cast_const_char ud, POST_CHAR))) *p = 0;
+ 		s0 = init_str();
+ 		s0l = 0;
+ 		add_conv_str(&s0, &s0l, ud, (int)strlen(cast_const_char ud), -1);
+
diff --git a/pkgs/by-name/li/links2/package.nix b/pkgs/by-name/li/links2/package.nix
index 885bfb3c1158..3b669f53ac46 100644
--- a/pkgs/by-name/li/links2/package.nix
+++ b/pkgs/by-name/li/links2/package.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
   ];
 
+  patches = [ ./gcc-16.patch ];
+
   configureFlags = [
     "--with-ssl"
   ]
@@ -76,6 +78,5 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "links";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    broken = true;
   };
 })
