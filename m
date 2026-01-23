From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libredirect: abort if rewritten UNIX socket path is too long
Date: Fri, 23 Jan 2026 20:44:58 +0000
Message-ID: <483171.patch.34724e698890@nixpkgs.nixlore.dev>
In-Reply-To: <483171@nixpkgs.nixlore.dev>
References: <483171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483171/commits/34724e6988909925059c1658b22a0dbe2ed7f324
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use snprintf instead of strncpy to make it easier/more efficient to
detect truncation.

abort() (and nothing else) is already used for error handling in
rewrite(), so use that here too, in bind() and connect().
---
 pkgs/by-name/li/libredirect/libredirect.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libredirect/libredirect.c b/pkgs/by-name/li/libredirect/libredirect.c
index f700547c307c..c1a6720692ec 100644
--- a/pkgs/by-name/li/libredirect/libredirect.c
+++ b/pkgs/by-name/li/libredirect/libredirect.c
@@ -120,8 +120,10 @@ WRAPPER(int, bind)(int socket, const struct sockaddr *addr, socklen_t addr_len)
         struct sockaddr_un real_addr_un = *(struct sockaddr_un *)addr;
         const char *sun_path = rewrite(real_addr_un.sun_path, buf);
         if (sun_path != real_addr_un.sun_path) {
-            strncpy(real_addr_un.sun_path, buf, sizeof(real_addr_un.sun_path) - 1);
-            real_addr_un.sun_path[sizeof(real_addr_un.sun_path) - 1] = '\0';
+            int n = snprintf(real_addr_un.sun_path, sizeof(real_addr_un.sun_path), "%s", buf);
+            if (n < 0 || n >= sizeof(real_addr_un.sun_path)) {
+                abort();
+            }
             real_addr = (struct sockaddr *)&real_addr_un;
             addr_len = offsetof(struct sockaddr_un, sun_path) + strlen(real_addr_un.sun_path) + 1;
         }
@@ -139,8 +141,10 @@ WRAPPER(int, connect)(int socket, const struct sockaddr *addr, socklen_t addr_le
         struct sockaddr_un real_addr_un = *(struct sockaddr_un *)addr;
         const char *sun_path = rewrite(real_addr_un.sun_path, buf);
         if (sun_path != real_addr_un.sun_path) {
-            strncpy(real_addr_un.sun_path, buf, sizeof(real_addr_un.sun_path) - 1);
-            real_addr_un.sun_path[sizeof(real_addr_un.sun_path) - 1] = '\0';
+            int n = snprintf(real_addr_un.sun_path, sizeof(real_addr_un.sun_path), "%s", buf);
+            if (n < 0 || n >= sizeof(real_addr_un.sun_path)) {
+                abort();
+            }
             real_addr = (struct sockaddr *)&real_addr_un;
             addr_len = offsetof(struct sockaddr_un, sun_path) + strlen(real_addr_un.sun_path) + 1;
         }
