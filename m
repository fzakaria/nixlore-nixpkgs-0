From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] libredirect: add test for 'connect'
Date: Fri, 19 Dec 2025 11:06:28 +0000
Message-ID: <472352.patch.03f7190cab88@nixpkgs.nixlore.dev>
In-Reply-To: <472352@nixpkgs.nixlore.dev>
References: <472352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472352/commits/03f7190cab88f8fffbcf4fea3c1084484028736c
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libredirect/test.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/by-name/li/libredirect/test.c b/pkgs/by-name/li/libredirect/test.c
index 02233f0274e0..6d8d3494c2fe 100644
--- a/pkgs/by-name/li/libredirect/test.c
+++ b/pkgs/by-name/li/libredirect/test.c
@@ -34,6 +34,35 @@ void test_bind(void) {
     close(fd);
 }
 
+void test_connect(void) {
+    // server
+    int server_fd = socket(AF_UNIX, SOCK_STREAM, 0);
+    assert(server_fd != -1);
+    struct sockaddr_un server_addr = {
+        .sun_family = AF_UNIX,
+        .sun_path = TESTSOCK,
+    };
+    unlink(TESTSOCK);
+    int bind_ret = bind(server_fd, (struct sockaddr *)&server_addr, sizeof(server_addr));
+    assert(bind_ret == 0);
+    int listen_ret = listen(server_fd, 5);
+    assert(listen_ret == 0);
+
+    // client
+    int client_fd = socket(AF_UNIX, SOCK_STREAM, 0);
+    assert(client_fd != -1);
+    struct sockaddr_un client_addr = {
+        .sun_family = AF_UNIX,
+        .sun_path = TESTSOCK,
+    };
+    int connect_ret = connect(client_fd, (struct sockaddr *)&client_addr, sizeof(client_addr));
+    assert(connect_ret == 0);
+
+    // clean up
+    close(server_fd);
+    close(client_fd);
+}
+
 void test_spawn(void) {
     pid_t pid;
     int ret;
@@ -177,6 +206,7 @@ int main(int argc, char *argv[])
     assert_mktemp_path(TESTDIR "/temp", "", buf);
 
     test_bind();
+    test_connect();
     test_spawn();
     test_system();
     test_stat_with_null_path();
