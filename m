From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] libredirect: add 'bind' for AF_UNIX
Date: Fri, 19 Dec 2025 11:06:24 +0000
Message-ID: <472352.patch.e6a936c760e0@nixpkgs.nixlore.dev>
In-Reply-To: <472352@nixpkgs.nixlore.dev>
References: <472352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472352/commits/e6a936c760e078f5f2e52673d6c4b36f1f6d945b
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libredirect/libredirect.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/li/libredirect/libredirect.c b/pkgs/by-name/li/libredirect/libredirect.c
index 89ca4844dd67..15dd549a6bcb 100644
--- a/pkgs/by-name/li/libredirect/libredirect.c
+++ b/pkgs/by-name/li/libredirect/libredirect.c
@@ -1,11 +1,14 @@
 #define _GNU_SOURCE
 #include <stdio.h>
 #include <stdarg.h>
+#include <stddef.h>
 #include <stdlib.h>
 #include <unistd.h>
 #include <dlfcn.h>
+#include <sys/socket.h>
 #include <sys/types.h>
 #include <sys/stat.h>
+#include <sys/un.h>
 #include <sys/xattr.h>
 #include <fcntl.h>
 #include <limits.h>
@@ -108,6 +111,25 @@ static int open_needs_mode(int flags)
    it contains only what we needed for programs in Nixpkgs. Just add
    more functions as needed. */
 
+WRAPPER(int, bind)(int socket, const struct sockaddr *addr, socklen_t addr_len)
+{
+    int (*bind_real) (int, const struct sockaddr *, socklen_t) = LOOKUP_REAL(bind);
+    char buf[PATH_MAX];
+    const struct sockaddr *real_addr = addr;
+    if (addr->sa_family == AF_UNIX) {
+	    struct sockaddr_un real_addr_un = *(struct sockaddr_un *)addr;
+	    const char *sun_path = rewrite(real_addr_un.sun_path, buf);
+	    if (sun_path != real_addr_un.sun_path) {
+		    strncpy(real_addr_un.sun_path, buf, sizeof(real_addr_un.sun_path) - 1);
+		    real_addr_un.sun_path[sizeof(real_addr_un.sun_path) - 1] = '\0';
+		    real_addr = (struct sockaddr *)&real_addr_un;
+		    addr_len = offsetof(struct sockaddr_un, sun_path) + strlen(real_addr_un.sun_path) + 1;
+	    }
+    }
+    return bind_real(socket, real_addr, addr_len);
+}
+WRAPPER_DEF(bind)
+
 WRAPPER(int, open)(const char * path, int flags, ...)
 {
     int (*open_real) (const char *, int, ...) = LOOKUP_REAL(open);
