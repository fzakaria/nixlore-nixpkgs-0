From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] libredirect: add 'remove'
Date: Fri, 19 Dec 2025 11:06:23 +0000
Message-ID: <472352.patch.f9be01f4c036@nixpkgs.nixlore.dev>
In-Reply-To: <472352@nixpkgs.nixlore.dev>
References: <472352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472352/commits/f9be01f4c03636c1765e46a144498339c66baf64
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libredirect/libredirect.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libredirect/libredirect.c b/pkgs/by-name/li/libredirect/libredirect.c
index cc614f264823..89ca4844dd67 100644
--- a/pkgs/by-name/li/libredirect/libredirect.c
+++ b/pkgs/by-name/li/libredirect/libredirect.c
@@ -460,6 +460,14 @@ WRAPPER(int, unlinkat)(int dirfd, const char *path, int flags)
 }
 WRAPPER_DEF(unlinkat)
 
+WRAPPER(int, remove)(const char *path)
+{
+    int (*remove_real) (const char *path) = LOOKUP_REAL(remove);
+    char buf[PATH_MAX];
+    return remove_real(rewrite(path, buf));
+}
+WRAPPER_DEF(remove)
+
 WRAPPER(int, rmdir)(const char *path)
 {
     int (*rmdir_real) (const char *path) = LOOKUP_REAL(rmdir);
