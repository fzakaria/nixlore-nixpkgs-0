From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] w3m: drop unused patches
Date: Tue, 01 Dec 2026 11:56:14 +0000
Message-ID: <596075.patch.6f866427e475@nixpkgs.nixlore.dev>
In-Reply-To: <596075@nixpkgs.nixlore.dev>
References: <596075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596075/commits/6f866427e475992fa0116484f5ab49ad5e2511d8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* RAND_egd.libressl.patch only touched code guarded by USE_EGD, which
configure never defines.
* https.patch is a Fedora patch from 2011 that re-enables the exec: URL
scheme and the news/nntp group schemes, which upstream keeps disabled.
---
 pkgs/by-name/w3/w3m/RAND_egd.libressl.patch | 11 -----------
 pkgs/by-name/w3/w3m/https.patch             | 19 -------------------
 pkgs/by-name/w3/w3m/package.nix             |  5 -----
 3 files changed, 35 deletions(-)
 delete mode 100644 pkgs/by-name/w3/w3m/RAND_egd.libressl.patch
 delete mode 100644 pkgs/by-name/w3/w3m/https.patch

diff --git a/pkgs/by-name/w3/w3m/RAND_egd.libressl.patch b/pkgs/by-name/w3/w3m/RAND_egd.libressl.patch
deleted file mode 100644
index 49dd417d1c39..000000000000
--- a/pkgs/by-name/w3/w3m/RAND_egd.libressl.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/url.c  2014-07-14 12:31:30.476563116 +0200
-+++ b/url.c   2014-07-14 12:32:16.364918248 +0200
-@@ -268,7 +268,7 @@ init_PRNG()
-     if (RAND_status())
- 	return;
-     if ((file = RAND_file_name(buffer, sizeof(buffer)))) {
--#ifdef USE_EGD
-+#if defined(USE_EGD) && defined(HAVE_SSL_RAND_EGD)
- 	if (RAND_egd(file) > 0)
- 	    return;
- #endif
diff --git a/pkgs/by-name/w3/w3m/https.patch b/pkgs/by-name/w3/w3m/https.patch
deleted file mode 100644
index 31286a70d5ae..000000000000
--- a/pkgs/by-name/w3/w3m/https.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-Fedora patch; see https://bugzilla.redhat.com/show_bug.cgi?id=707994
-
---- old/url.c	2011-01-04 14:52:24.000000000 +0530
-+++ new/url.c	2011-09-02 18:25:43.305652690 +0530
-@@ -82,11 +82,11 @@
-     {"ftp", SCM_FTP},
-     {"local", SCM_LOCAL},
-     {"file", SCM_LOCAL},
--    /*  {"exec", SCM_EXEC}, */
-+    {"exec", SCM_EXEC}, 
-     {"nntp", SCM_NNTP},
--    /*  {"nntp", SCM_NNTP_GROUP}, */
-+    {"nntp", SCM_NNTP_GROUP}, 
-     {"news", SCM_NEWS},
--    /*  {"news", SCM_NEWS_GROUP}, */
-+    {"news", SCM_NEWS_GROUP}, 
-     {"data", SCM_DATA},
- #ifndef USE_W3MMAILER
-     {"mailto", SCM_MAILTO},
diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 2629e7d1eac4..1c3ca0788070 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -68,11 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "AR=${stdenv.cc.bintools.targetPrefix}ar" ];
 
-  patches = [
-    ./RAND_egd.libressl.patch
-    ./https.patch
-  ];
-
   postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
     ln -s ${mktable}/bin/mktable mktable
     # stop make from recompiling mktable
