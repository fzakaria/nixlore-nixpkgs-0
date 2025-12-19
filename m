From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] libredirect: add test for 'bind'
Date: Fri, 19 Dec 2025 11:06:27 +0000
Message-ID: <472352.patch.c63e9516f85a@nixpkgs.nixlore.dev>
In-Reply-To: <472352@nixpkgs.nixlore.dev>
References: <472352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472352/commits/c63e9516f85a4edd63757707e9d657bd70c6e45f
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libredirect/package.nix |  2 +-
 pkgs/by-name/li/libredirect/test.c      | 17 +++++++++++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libredirect/package.nix b/pkgs/by-name/li/libredirect/package.nix
index 59e98b5eca65..2981d4d41a20 100644
--- a/pkgs/by-name/li/libredirect/package.nix
+++ b/pkgs/by-name/li/libredirect/package.nix
@@ -124,7 +124,7 @@ else
     installCheckPhase = ''
       (
         source "$hook/nix-support/setup-hook"
-        NIX_REDIRECTS="/foo/bar/test=${coreutils}/bin/true:/bar/baz=$(mktemp -d)" ./test
+        NIX_REDIRECTS="/foo/bar/test=${coreutils}/bin/true:/bar/baz=$(mktemp -d):/run/sock=$PWD/test.sock" ./test
       )
     '';
 
diff --git a/pkgs/by-name/li/libredirect/test.c b/pkgs/by-name/li/libredirect/test.c
index 59a47d8a02ae..02233f0274e0 100644
--- a/pkgs/by-name/li/libredirect/test.c
+++ b/pkgs/by-name/li/libredirect/test.c
@@ -8,16 +8,32 @@
 #include <string.h>
 #include <unistd.h>
 
+#include <sys/socket.h>
 #include <sys/stat.h>
 #include <sys/types.h>
+#include <sys/un.h>
 #include <sys/wait.h>
 
 #define TESTDIR "/bar/baz"
 #define TESTPATH "/foo/bar/test"
+#define TESTSOCK "/run/sock"
 #define SUBTEST "./test sub"
 
 extern char **environ;
 
+void test_bind(void) {
+    int fd = socket(AF_UNIX, SOCK_STREAM, 0);
+    assert(fd != -1);
+    struct sockaddr_un addr = {
+        .sun_family = AF_UNIX,
+        .sun_path = TESTSOCK,
+    };
+    unlink(TESTSOCK);
+    int ret = bind(fd, (struct sockaddr *)&addr, sizeof(addr));
+    assert(ret == 0);
+    close(fd);
+}
+
 void test_spawn(void) {
     pid_t pid;
     int ret;
@@ -160,6 +176,7 @@ int main(int argc, char *argv[])
     assert(mktemp(buf) == buf);
     assert_mktemp_path(TESTDIR "/temp", "", buf);
 
+    test_bind();
     test_spawn();
     test_system();
     test_stat_with_null_path();
