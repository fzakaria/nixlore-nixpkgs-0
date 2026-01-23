From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libredirect: fix type of listxattr, llistxattr func pointers
Date: Fri, 23 Jan 2026 20:44:59 +0000
Message-ID: <483171.patch.f8d95d174a50@nixpkgs.nixlore.dev>
In-Reply-To: <483171@nixpkgs.nixlore.dev>
References: <483171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483171/commits/f8d95d174a505957b41fcd4a31da1364ad702cf3
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy paste mistake.
---
 pkgs/by-name/li/libredirect/libredirect.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libredirect/libredirect.c b/pkgs/by-name/li/libredirect/libredirect.c
index c1a6720692ec..29169facf8ed 100644
--- a/pkgs/by-name/li/libredirect/libredirect.c
+++ b/pkgs/by-name/li/libredirect/libredirect.c
@@ -390,7 +390,7 @@ WRAPPER_DEF(opendir)
 #if !defined(__APPLE__)
 WRAPPER(ssize_t, listxattr)(const char * path, char * list, size_t size)
 {
-    int (*listxattr_real) (const char *, char *, size_t) = LOOKUP_REAL(listxattr);
+    ssize_t (*listxattr_real) (const char *, char *, size_t) = LOOKUP_REAL(listxattr);
     char buf[PATH_MAX];
     return listxattr_real(rewrite(path, buf), list, size);
 }
@@ -400,7 +400,7 @@ WRAPPER_DEF(listxattr);
 #if !defined(__APPLE__)
 WRAPPER(ssize_t, llistxattr)(const char * path, char * list, size_t size)
 {
-    int (*llistxattr_real) (const char *, char *, size_t) = LOOKUP_REAL(llistxattr);
+    ssize_t (*llistxattr_real) (const char *, char *, size_t) = LOOKUP_REAL(llistxattr);
     char buf[PATH_MAX];
     return llistxattr_real(rewrite(path, buf), list, size);
 }
